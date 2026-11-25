# David — Seu parceiro imobiliário — v2
Site responsivo e CRM privado para Pernambuco, com Next.js e Supabase.

## Publicação pelo celular
1. Extraia o ZIP. No GitHub (modo desktop do navegador se necessário), crie um repositório privado `david-imoveis`. Envie o conteúdo extraído preservando as pastas, não o ZIP. Se o seletor não aceitar pastas, use GitHub Codespaces pelo navegador (se disponível na sua conta) e importe o ZIP pelo terminal: `unzip David_V2.zip -d /tmp/david && cp -a /tmp/david/david-v2/. . && git add . && git commit -m 'Projeto inicial' && git push`. Envie o ZIP ao Codespace antes de executar. Não envie arquivos .env reais.
2. Em https://supabase.com/dashboard crie um projeto. Abra SQL Editor, cole `supabase/schema.sql` e execute uma única vez. Em Authentication > Users crie seu usuário com email e senha; copie o UUID. Execute `insert into public.admins(id) values ('SEU_UUID');` substituindo o valor. Desabilite cadastro público em Authentication; somente o administrador autorizado terá acesso às tabelas.
3. Em Project Settings/API (ou Connect), obtenha URL, chave anon/publishable e a chave service_role legada (se disponível). Nunca divulgue a service_role. 
4. Em https://vercel.com/new importe o repositório. Selecione Next.js. Configure `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY` em Environment Variables. Deploy. A URL pública recebe contatos; `/crm` abre o painel. Se alterar variáveis, faça novo deploy.
5. Opcional: configure `OPENAI_API_KEY` e `OPENAI_MODEL` (padrão gpt-4.1-mini) no Vercel. A API é cobrada separadamente da assinatura ChatGPT. A IA recebe etapa, FGTS e existência de entrada, não nome ou telefone.

## Teste obrigatório antes de divulgar
- Envie um contato fictício com autorização, entre em /crm, confirme o registro, altere etapa e retorne após recarregar.
- Confirme que usuário sem autorização não lê os contatos. Teste agenda, catálogo, comissão, exclusão e IA (opcional).
- A página pública não contém simulador nem solicita renda, entrada ou FGTS. Configure NEXT_PUBLIC_RESPONSAVEL com a identificação do responsável credenciado antes de divulgar.
- Identifique o corretor (nome e registro profissional aplicável), publique aviso de privacidade completo com contato, retenção e direitos dos titulares antes de captar dados reais. Adicione proteção antispam/rate limiting ao endpoint público, backups e monitoramento antes de divulgação ampla. Evite documentos pessoais nas anotações.

## Limites desta versão
CRM, captação, fonte UTM, catálogo privado, agenda e retornos consultáveis no painel, relatórios, comissão e sugestões de IA opcionais. Não inclui envio automático de WhatsApp, notificações em segundo plano, páginas individuais de empreendimentos, upload de documentos, integração bancária ou aprovação de crédito. Não há hospedagem incluída. Planos gratuitos sujeitos a limites e termos dos provedores; verifique elegibilidade comercial. Build automatizado via GitHub Actions; não substitui testes de integração. 

## Local
Node.js 22, `npm install`, copie `.env.example` para `.env.local`, preencha as chaves e rode `npm run dev`.
