-- ============================================================
-- SCRIPT DE LIMPEZA COMPLETA
-- Execute antes de rodar supabase-schema.sql novamente
-- Ordem correta: policies -> triggers -> functions -> tables
-- ============================================================

-- ============================================
-- PASSO 1: REMOVER TODAS AS POLITICAS RLS
-- (as policies dependem das functions, precisam ir primeiro)
-- ============================================

-- Grupos
DROP POLICY IF EXISTS "Grupos visiveis publicamente" ON public.grupos;
DROP POLICY IF EXISTS "Usuarios autenticados criam grupo" ON public.grupos;
DROP POLICY IF EXISTS "Admins atualizam grupos" ON public.grupos;
DROP POLICY IF EXISTS "Admins deletam grupos" ON public.grupos;
DROP POLICY IF EXISTS "Owner atualiza grupo" ON public.grupos;
DROP POLICY IF EXISTS "Owner deleta grupo" ON public.grupos;

-- Usuarios_grupo
DROP POLICY IF EXISTS "Membros veem admins" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Usuarios veem proprio vinculo" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Usuarios criam proprio vinculo" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Admins aprovam pending" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Admins removem admins" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Owner remove membros" ON public.usuarios_grupo;
DROP POLICY IF EXISTS "Admins recusam pendentes" ON public.usuarios_grupo;

-- Jogadores
DROP POLICY IF EXISTS "Jogadores visiveis publicamente" ON public.jogadores;
DROP POLICY IF EXISTS "Admins inserem jogadores" ON public.jogadores;
DROP POLICY IF EXISTS "Admins atualizam jogadores" ON public.jogadores;
DROP POLICY IF EXISTS "Admins deletam jogadores" ON public.jogadores;

-- Rodadas e Gols
DROP POLICY IF EXISTS "Rodadas visiveis publicamente" ON public.rodadas;
DROP POLICY IF EXISTS "Admins inserem rodadas" ON public.rodadas;
DROP POLICY IF EXISTS "Admins atualizam rodadas" ON public.rodadas;
DROP POLICY IF EXISTS "Admins deletam rodadas" ON public.rodadas;
DROP POLICY IF EXISTS "Gols visiveis publicamente" ON public.gols_rodada;
DROP POLICY IF EXISTS "Admins inserem gols" ON public.gols_rodada;
DROP POLICY IF EXISTS "Admins atualizam gols" ON public.gols_rodada;
DROP POLICY IF EXISTS "Admins deletam gols" ON public.gols_rodada;

-- ============================================
-- PASSO 2: REMOVER TRIGGERS
-- ============================================

DROP TRIGGER IF EXISTS trg_link_auth_user ON auth.users;
DROP TRIGGER IF EXISTS trg_check_limite_usuarios_grupo ON public.usuarios_grupo;
DROP TRIGGER IF EXISTS trg_check_limite_jogadores ON public.jogadores;
DROP TRIGGER IF EXISTS trg_owner_auto_approved ON public.usuarios_grupo;

-- ============================================
-- PASSO 3: REMOVER FUNCOES
-- ============================================

DROP FUNCTION IF EXISTS public.link_user_to_group();
DROP FUNCTION IF EXISTS public.check_limite_usuarios_grupo();
DROP FUNCTION IF EXISTS public.check_limite_jogadores();
DROP FUNCTION IF EXISTS public.is_admin_do_grupo(uuid);
DROP FUNCTION IF EXISTS public.is_owner_do_grupo(uuid);
DROP FUNCTION IF EXISTS public.set_owner_approved();

-- ============================================
-- PASSO 4: DESABILITAR RLS E REMOVER TABELAS
-- ============================================

ALTER TABLE IF EXISTS public.grupos DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.usuarios_grupo DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.jogadores DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.rodadas DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.gols_rodada DISABLE ROW LEVEL SECURITY;

DROP TABLE IF EXISTS public.gols_rodada CASCADE;
DROP TABLE IF EXISTS public.rodadas CASCADE;
DROP TABLE IF EXISTS public.jogadores CASCADE;
DROP TABLE IF EXISTS public.usuarios_grupo CASCADE;
DROP TABLE IF EXISTS public.grupos CASCADE;

-- ============================================
-- VERIFICACAO: todas as tabelas public devem estar vazias
-- SELECT tablename FROM pg_tables WHERE schemaname = 'public';
-- ============================================
