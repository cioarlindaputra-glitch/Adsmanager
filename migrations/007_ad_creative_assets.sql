CREATE TABLE IF NOT EXISTS public.ad_creative_assets (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  brand_id uuid NOT NULL REFERENCES public.brands(id) ON DELETE CASCADE,
  connection_id uuid NOT NULL REFERENCES public.meta_connections(id) ON DELETE CASCADE,
  campaign_id text NOT NULL DEFAULT '',
  campaign_name text NOT NULL DEFAULT '',
  adset_id text NOT NULL,
  ad_id text NOT NULL,
  ad_name text NOT NULL DEFAULT '',
  creative_id text,
  creative_name text NOT NULL DEFAULT '',
  creative_title text NOT NULL DEFAULT '',
  creative_body text NOT NULL DEFAULT '',
  thumbnail_url text,
  image_url text,
  object_story_spec jsonb NOT NULL DEFAULT '{}'::jsonb,
  effective_status text NOT NULL DEFAULT '',
  fetched_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (connection_id, ad_id)
);
CREATE INDEX IF NOT EXISTS ad_creative_assets_brand_adset_idx ON public.ad_creative_assets (brand_id, adset_id);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.ad_creative_assets TO adsmanager_app;
