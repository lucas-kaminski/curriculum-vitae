# CLAUDE.md

Fatos de conteúdo e estilo do CV: `~/.claude/reference/carreira.md`, seção «CV do Lucas». Aqui ficam só as pegadinhas do repo.

- **Duas páginas é o teto.** Depois de editar, conferir `pdfinfo dist/Lucas_Kaminski_CV.pdf` e olhar as páginas em PNG (`pdftoppm`). Uma linha a mais empurra o rodapé para uma página nova.
- **A linha de Skills cabe numa linha só** (~75 caracteres). Se quebrar, a Financial Move desce e o CV vai a três páginas. O ajuste fino de altura é o `margin-bottom` do `li`, não cortar bullet.
- **`.entry` tem `break-inside: avoid`.** Página a mais costuma ser uma empresa inteira empurrada, não falta de espaço.
- **O build roda o Chrome duas vezes e isso fica.** O rodapé vem do `tfoot` e do `?pages=N`. `position: fixed` não repete no print do Chrome: joga o rodapé no topo da página seguinte.
- **O pre-commit só roda se `core.hooksPath` apontar para `.githooks`.** Num clone novo, conferir com `git config core.hooksPath`. Sem ele, as previews e a release ficam para trás.
- **Na VPS de dev só o timer está ligado** (`cv-refresh.timer` + `cv-refresh.service`). A `cv-refresh-shutdown.service` era do PC. Com `Persistent=true`, um dia perdido roda quando a VPS volta.
- **Telefone linka `wa.me`, nunca `tel:`.**
- **O CV não lista o próprio repo.** O `curriculum-vitae` aparece só no site e no LinkedIn.
