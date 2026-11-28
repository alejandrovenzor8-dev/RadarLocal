import { z } from "zod";

export const publicPlanCardKey = (code: string) => `public_plan_card_${code}`;

export const publicPlanCard = z.object({
  position: z.number().int().min(0).max(1000),
  appearance: z.enum(["free", "basic", "featured"]),
  recommended: z.boolean(),
  badge: z.string().trim().max(80),
  tagline: z.string().trim().max(240),
  actionLabel: z.string().trim().max(80),
  features: z.array(z.object({
    label: z.string().trim().min(1).max(240),
    included: z.boolean(),
    comparisonKey: z.string().trim().min(1).max(40).optional(),
    comparisonValue: z.string().trim().min(1).max(160).optional(),
  })).max(24),
  comparison: z.record(
    z.string(),
    z.union([z.boolean(), z.string().trim().min(1).max(160)]),
  ).optional().catch(undefined),
});

export type PublicPlanCard = z.infer<typeof publicPlanCard>;
