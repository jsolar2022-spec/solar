-- Add start and end checklist template IDs to service_orders
ALTER TABLE public.service_orders
ADD COLUMN IF NOT EXISTS checklist_template_id_start TEXT,
ADD COLUMN IF NOT EXISTS checklist_template_id_end TEXT;

-- Rename existing checklist_template_id to checklist_template_id_end for backward compatibility
-- This helps existing data continue to work
UPDATE public.service_orders 
SET checklist_template_id_end = checklist_template_id 
WHERE checklist_template_id IS NOT NULL AND checklist_template_id_end IS NULL;

-- Add columns for completed checklists (start and end)
ALTER TABLE public.service_orders
ADD COLUMN IF NOT EXISTS completed_checklist_start JSONB,
ADD COLUMN IF NOT EXISTS completed_checklist_end JSONB;

-- Migrate existing completed_checklist data to completed_checklist_end
UPDATE public.service_orders 
SET completed_checklist_end = completed_checklist 
WHERE completed_checklist IS NOT NULL AND completed_checklist_end IS NULL;

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_service_orders_checklist_start ON public.service_orders(checklist_template_id_start);
CREATE INDEX IF NOT EXISTS idx_service_orders_checklist_end ON public.service_orders(checklist_template_id_end);
