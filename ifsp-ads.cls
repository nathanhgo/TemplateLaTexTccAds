%% ifsp-ads.cls
%% Classe customizada para TCC ADS - IFSP Jacareí
%% Baseada no abntex2
%% Autor: Especialista TI (Gemini)

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ifsp-ads}[2025/12/24 v1.0 Modelo TCC IFSP Jacarei]

% --- 1. Herança da Classe Base ---
% Passamos as opções padrão: A4, fonte 12pt, anverso e verso (twoside) ou apenas anverso (oneside)
\LoadClass[
	12pt,
	openright,
	oneside,      % O manual sugere impressão só frente em alguns pontos, mas anverso/verso em paginação. Ajuste conforme necessidade.
	a4paper,
	english,
	brazil
]{abntex2}

% --- 2. Tipografia (Fonte Arial/Helvetica) ---
% O manual exige Arial tamanho 12 
\RequirePackage[scaled]{helvet}
\renewcommand*\familydefault{\sfdefault}
\RequirePackage[T1]{fontenc}

% --- 3. Margens (Override ABNT) ---
% O manual exige 3cm em TODAS as margens 
\RequirePackage{geometry}
\geometry{
    left=3cm,
    top=3cm,
    right=3cm,
    bottom=3cm
}

% --- 4. Configurações de Capa Customizada ---
% Baseado na página 1 do manual 
\renewcommand{\imprimircapa}{%
  \begin{capa}%
    \center
    {\ABNTEXchapterfont\bfseries\MakeUppercase{Instituto Federal de Educação, Ciência e Tecnologia de São Paulo}} \\
    {\ABNTEXchapterfont\bfseries\MakeUppercase{Câmpus Jacareí}} \\
    \vspace{4cm}

    {\ABNTEXchapterfont\bfseries\Large\MakeUppercase{\imprimirtitulo}} \\
    \vspace{2cm}

    {\large\imprimirautor} \\
    \vfill

    {\bfseries\large\imprimirlocal} \\
    {\bfseries\large\imprimirdata}
    \vspace*{1cm}
  \end{capa}
}

% --- 5. Folha de Rosto Customizada ---
% Ajuste do preâmbulo automático para ADS
\preambulo{Trabalho de Conclusão do Curso de Graduação Tecnólogo em Análise e Desenvolvimento de Sistemas, orientado pelo(a) \imprimirorientador.}

% --- 6. Ajuste de Cabeçalhos e Numeração ---
% O manual pede numeração reiniciando em 1 na introdução 
% Vamos criar um hook para o comando \textual
\let\oldtextual\textual
\renewcommand{\textual}{%
  \oldtextual%
  \pagenumbering{arabic}% Reinicia contagem
  \setcounter{page}{1}% Força o número 1
}