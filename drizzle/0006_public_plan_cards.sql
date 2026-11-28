INSERT INTO "plans" ("code", "name", "price_minor", "currency", "status")
VALUES
  ('GRATUITO', 'Gratuito', 0, 'MXN', 'PUBLICADO'),
  ('BASICO', 'Básico', 34900, 'MXN', 'PUBLICADO'),
  ('PLUS', 'Plus', 59900, 'MXN', 'PUBLICADO')
ON CONFLICT ("code") DO NOTHING;
--> statement-breakpoint
INSERT INTO "platform_settings" ("key", "value", "status")
VALUES
  ('public_plan_card_GRATUITO', '{
    "position": 0, "appearance": "free", "recommended": false, "badge": "Concepto",
    "tagline": "Sé una opción cuando te busquen.", "actionLabel": "Crear mi ficha gratis",
    "features": [
      {"label": "Ficha básica: nombre, categoría, zona, teléfono y horario", "included": true},
      {"label": "Apareces en búsquedas y en el mapa", "included": true},
      {"label": "Alta y cambios con ayuda del equipo de RadarLocal", "included": true},
      {"label": "Editar tu perfil tú mismo", "included": false},
      {"label": "Aparecer en los primeros lugares", "included": false},
      {"label": "Subir promociones", "included": false}
    ]
  }'::jsonb, 'PUBLICADO'),
  ('public_plan_card_BASICO', '{
    "position": 1, "appearance": "basic", "recommended": false, "badge": "Concepto",
    "tagline": "Toma el control de tu perfil.", "actionLabel": "Empezar con Básico",
    "features": [
      {"label": "Todo lo del plan Gratuito", "included": true},
      {"label": "Edita tu perfil cuando quieras: fotos, descripción, servicios y horarios", "included": true},
      {"label": "Apareces antes que los perfiles gratuitos", "included": true},
      {"label": "1 promoción mensual activa", "included": true},
      {"label": "Estadísticas básicas: visitas y clics", "included": true},
      {"label": "Primeros lugares de tu categoría", "included": false},
      {"label": "Espacios destacados del inicio", "included": false}
    ]
  }'::jsonb, 'PUBLICADO'),
  ('public_plan_card_PLUS', '{
    "position": 2, "appearance": "featured", "recommended": true, "badge": "Concepto",
    "tagline": "Máxima visibilidad para vender más.", "actionLabel": "Empezar con Plus",
    "features": [
      {"label": "Todo lo del plan Básico", "included": true},
      {"label": "Primeros lugares en tu categoría y en búsquedas", "included": true},
      {"label": "Espacios destacados del inicio y en Promociones de la semana", "included": true},
      {"label": "Promociones semanales y mensuales ilimitadas", "included": true},
      {"label": "Catálogo de productos o servicios", "included": true},
      {"label": "Estadísticas avanzadas y contactos", "included": true},
      {"label": "Soporte prioritario", "included": true}
    ]
  }'::jsonb, 'PUBLICADO')
ON CONFLICT ("key") DO NOTHING;
