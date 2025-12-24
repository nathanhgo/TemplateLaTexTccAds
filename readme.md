# Template TCC - ADS IFSP Jacareí (LaTeX)

Este projeto contém o modelo (template) em LaTeX configurado para a escrita do Trabalho de Conclusão de Curso (TCC) do curso de **Análise e Desenvolvimento de Sistemas** do **IFSP - Campus Jacareí**.

O modelo utiliza a classe customizada `ifsp-ads`, baseada na norma ABNT (através do pacote `abntex2`), garantindo que a formatação automática (margens, fontes, citações, bibliografia) esteja em conformidade com as exigências da instituição.

---

## 🛠️ Alterações e Customizações

Este projeto é uma especialização da classe `abntex2` com as seguintes adaptações:

### 1. Estruturais (IFSP)
* **Capa e Folha de Rosto:** Layout ajustado para o padrão visual do IFSP Jacareí.
* **Folha de Aprovação:** Campos pré-definidos para a banca examinadora do curso de ADS.
* **Metadados:** Comandos personalizados (`\instituicao`, `\orientador`, `\coorientador`) integrados à geração do PDF.

### 2. Técnicas (Correções de Compatibilidade)
Para garantir a compilação correta em ambientes Linux modernos (especificamente Arch Linux/CachyOS) e evitar conflitos com fontes proprietárias, foram aplicadas as seguintes configurações no `main.tex`:

* **Fonte:** Substituição da fonte padrão Helvetica (que frequentemente apresenta erros de mapeamento `pdfTeX error: invalid font identifier`) pela **Latin Modern** (`\usepackage{lmodern}`), que é nativa do LaTeX, visualmente robusta e livre de erros de licenciamento ou mapa de bits.
* **Codificação:** Configuração explícita de `\usepackage[T1]{fontenc}` para suporte correto a hifenização e caracteres acentuados.
* **Microtype:** O pacote `microtype` foi configurado para evitar crashes de expansão de fontes (`expansion=false` pode ser necessário dependendo da versão do TeX Live), priorizando a estabilidade da compilação.

---

## 🚀 Como Executar

### Pré-requisitos

Você precisará de uma distribuição LaTeX instalada.

**Windows:**
* MiKTeX ou TeX Live.

**Linux (Arch/Manjaro/CachyOS):**
Devido à modularização dos pacotes no Arch, é necessário instalar os grupos de fontes e extras:
```bash
sudo pacman -S texlive-basic texlive-fontsrecommended texlive-latexextra texlive-plaingeneric
sudo updmap-sys
```

**Debian/Ubuntu:**
```bash
sudo apt install texlive-full
```

### Compilando o Projeto
A compilação de documentos LaTeX com bibliografia requer uma sequência específica de comandos para gerar os índices e referências cruzadas.

**Opção A - Usando VSCode:**
1. Instale a extensão *Latext Workshop*
2. Abra o arquivo *main.tex*
3. Pressione *Ctrl+Alt+B* ou ou clique no botão de *Run* no canto superior direito, o processo automatizado será iniciado

**Opção B - Via terminal (manual):**
Na raiz do projeto, execute a seguinte sequência:
1. Compila a estrutura inicial: ```pdftitle main.tex```
2. Gera a bibliografia: ```bibtex main```
3. Cruza as referências e índices (execute duas vezes): ```pdflatex main.tex``` e ```pdflatex main.tex```

**Opção C - Via Terminal (Automático com latexmk):**
Se tiver o latexmk instalado (recomendado): ```latexmk -pdf main.tex```

📂 Estrutura de Arquivos

    main.tex: Arquivo principal. É aqui que você escreve o texto dos capítulos e organiza a estrutura.

    ifsp-ads.cls: Arquivo de classe. Contém a "programação" do layout (não altere a menos que saiba o que está fazendo).

    referencias.bib: Banco de dados das referências bibliográficas (formato BibTeX).

    imagens/: Pasta recomendada para salvar as figuras do trabalho.

📝 Dicas de Escrita

    Citações: Use \citeonline{chave} para citações no texto (Ex: "Segundo Silva (2020)...") e \cite{chave} para citações no final da frase (Ex: "...conforme estudos recentes (SILVA, 2020).").

    Quebra de Linha: Evite usar \\ para pular parágrafos. Deixe uma linha em branco no código .tex.
