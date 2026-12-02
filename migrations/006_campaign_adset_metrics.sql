CREATE TABLE IF NOT EXISTS public.campaign_daily_metrics (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  brand_id uuid NOT NULL REFERENCES public.brands(id) ON DELETE CASCADE,
  connection_id uuid NOT NULL REFERENCES public.meta_connections(id) ON DELETE CASCADE,
  campaign_id text NOT NULL,
  campaign_name text NOT NULL DEFAULT '',
  day date NOT NULL,
  spend numeric NOT NULL DEFAULT 0,
  impressions bigint NOT NULL DEFAULT 0,
  link_clicks bigint NOT NULL DEFAULT 0,
  reach bigint NOT NULL DEFAULT 0,
  inline_link_clicks bigint NOT NULL DEFAULT 0,
  raw_actions jsonb NOT NULL DEFAULT '[]'::jsonb,
  fetched_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (connection_id, campaign_id, day)
);
CREATE INDEX IF NOT EXISTS campaign_daily_metrics_brand_day_idx ON public.campaign_daily_metrics (brand_id, day);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.campaign_daily_metrics TO adsmanager_app;

CREATE TABLE IF NOT EXISTS public.adset_daily_metrics (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  brand_id uuid NOT NULL REFERENCES public.brands(id) ON DELETE CASCADE,
  connection_id uuid NOT NULL REFERENCES public.meta_connections(id) ON DELETE CASCADE,
  campaign_id text NOT NULL,
  campaign_name text NOT NULL DEFAULT '',
  adset_id text NOT NULL,
  adset_name text NOT NULL DEFAULT '',
  day date NOT NULL,
  spend numeric NOT NULL DEFAULT 0,
  impressions bigint NOT NULL DEFAULT 0,
  link_clicks bigint NOT NULL DEFAULT 0,
  reach bigint NOT NULL DEFAULT 0,
  raw_actions jsonb NOT NULL DEFAULT '[]'::jsonb,
  fetched_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (connection_id, adset_id, day)
);
CREATE INDEX IF NOT EXISTS adset_daily_metrics_brand_day_idx ON public.adset_daily_metrics (brand_id, day);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.adset_daily_metrics TO adsmanager_app;
