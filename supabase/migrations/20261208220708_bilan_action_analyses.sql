-- Bilan d'action à copier-coller (diagnostic pro).
-- Décision du 11 octobre 2026, spécifiée le 8 décembre 2026 : une étape
-- optionnelle entre l'évaluation des 9 clés et les résultats permet au pro
-- de décrire son action ; l'IA produit un bilan institutionnel (150 à 250
-- mots) prêt à transmettre, affiché dans les résultats et dans Mon espace.
-- Deux colonnes sur public.analyses :
--   bilan_action : le texte du bilan généré par l'IA
--   bilan_champs : les champs saisis (nb_seances, nb_heures, description, commentaire)
-- Pas de changement RLS : les policies existantes de la table (lecture et
-- écriture par l'auteur de la ligne) couvrent ces colonnes.

ALTER TABLE IF EXISTS public.analyses
  ADD COLUMN IF NOT EXISTS bilan_action text;

ALTER TABLE IF EXISTS public.analyses
  ADD COLUMN IF NOT EXISTS bilan_champs jsonb;

COMMENT ON COLUMN public.analyses.bilan_action IS 'Bilan d''action généré par l''IA (diagnostic pro), réaffiché dans Mon espace';
COMMENT ON COLUMN public.analyses.bilan_champs IS 'Champs saisis à l''étape Bilan d''action : nb_seances, nb_heures, description, commentaire';
