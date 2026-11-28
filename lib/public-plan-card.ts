import { z } from "zod";

export const publicPlanCard = z.object({
  position: z.number().int().nonnegative(),
  appearance: z.enum(["free", "basic", "featured"]),
  recommended: z.boolean(),
  badge: z.string(),
  tagline: z.string(),
  actionLabel: z.string(),
  features: z.array(z.object({ label: z.string(), included: z.boolean() })),
});

export type PublicPlanCard = z.infer<typeof publicPlanCard>;
