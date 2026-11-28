UPDATE "platform_settings" AS setting
SET "value" = jsonb_set(setting."value", '{comparison}', defaults.cells),
    "updated_at" = now()
FROM (VALUES
  ('public_plan_card_GRATUITO', '{
  "discovery": true,
  "contact": true,
  "editing": false,
  "photos": "1 (portada)",
  "ranking": "Después de los planes de pago",
  "promotions": false,
  "catalog": false,
  "analytics": false,
  "homepage": false,
  "support": "Por solicitud"
}'::jsonb),
  ('public_plan_card_BASICO', '{
  "discovery": true,
  "contact": true,
  "editing": true,
  "photos": "Hasta 10",
  "ranking": "Antes que los gratuitos",
  "promotions": "1 mensual",
  "catalog": false,
  "analytics": "Básicas",
  "homepage": false,
  "support": "Correo"
}'::jsonb),
  ('public_plan_card_PLUS', '{
  "discovery": true,
  "contact": true,
  "editing": true,
  "photos": "Ilimitadas",
  "ranking": "Primeros lugares",
  "promotions": "Semanales y mensuales ilimitadas",
  "catalog": true,
  "analytics": "Avanzadas + contactos",
  "homepage": true,
  "support": "Prioritario"
}'::jsonb)
) AS defaults(key, cells)
WHERE setting."key" = defaults.key
  AND jsonb_typeof(setting."value") = 'object'
  AND NOT (setting."value" ? 'comparison');
