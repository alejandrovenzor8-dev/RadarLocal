export const planComparisonRows = [
  ["discovery", "Aparecer en búsquedas y mapa"],
  ["contact", "Información de contacto"],
  ["editing", "Editar tu propio perfil"],
  ["photos", "Fotos del negocio"],
  ["ranking", "Posición en resultados"],
  ["promotions", "Promociones"],
  ["catalog", "Catálogo"],
  ["analytics", "Estadísticas"],
  ["homepage", "Espacios en el inicio"],
  ["support", "Soporte"],
] as const;
import type { PublicPlanCard } from "./public-plan-card";


type ComparisonKey = typeof planComparisonRows[number][0];
type ComparisonValue = boolean | string;

const cardBenefits: Partial<Record<ComparisonKey, RegExp>> = {
  discovery: /^(apareces?|aparecer) en búsquedas/,
  contact: /^ficha básica:.*teléfono/,
  editing: /^(editar?|edita) tu perfil/,
  ranking: /^(apareces antes|primeros lugares|aparecer en los primeros lugares)/,
  promotions: /^(subir promociones|\d+ promoci[oó]n|promociones semanales)/,
  catalog: /^catálogo/,
  analytics: /^estadísticas/,
  homepage: /^espacios destacados del inicio/,
  support: /^(soporte|alta y cambios con ayuda)/,
};

const detailRows = new Set<ComparisonKey>(["photos", "ranking", "support"]);

export function comparePlanCards(plans: { name: string; card: PublicPlanCard | null }[]) {
  const comparisons = new Map<string, Partial<Record<ComparisonKey, ComparisonValue>>>();
  return plans.map(({ name, card }) => {
    const cells: Partial<Record<ComparisonKey, ComparisonValue>> = {};
    const inherits = card?.features.find(({ label, included }) =>
      included && /^todo lo del plan /i.test(label),
    );
    const inherited = inherits && comparisons.get(inherits.label.slice("Todo lo del plan ".length).toLowerCase());
    for (const [key] of planComparisonRows) {
      const pattern = cardBenefits[key];
      const benefits = card?.features.filter(({ label, comparisonKey }) =>
        comparisonKey ? comparisonKey === key : pattern?.test(label.toLowerCase()),
      ) ?? [];
      const included = benefits.find(benefit => benefit.included);
      const detail = card?.comparison?.[key];
      if (included) {
        cells[key] = included.comparisonValue ?? (
          detailRows.has(key) && typeof detail === "string" ? detail :
          key === "promotions" || key === "analytics" ? included.label : true
        );
      } else if (benefits.length && !(key === "ranking" && typeof detail === "string" && !benefits.some(benefit => benefit.comparisonKey))) {
        cells[key] = false;
      } else if (detailRows.has(key) && detail !== undefined) {
        cells[key] = detail;
      } else {
        cells[key] = inherited?.[key];
      }
    }
    comparisons.set(name.toLowerCase(), cells);
    return cells;
  });
}
