%% ifsp-ads.cls
%% Classe customizada para TCC ADS - IFSP Jacareí

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ifsp-ads}[Modelo TCC IFSP Jacarei]

% --- 1. Repasse de Opções para abntex2 ---
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{abntex2}%
}
\ProcessOptions\relax
\LoadClass[
	12pt,
	openright,
	oneside, % Imprime apenas frente (comum em TCCs digitais/monografias)
	a4paper,
	english,
	brazil
]{abntex2}

% --- Pacotes Fundamentais ---
\RequirePackage[scaled]{helvet} % Fonte Arial (clone Helvetica)
\renewcommand*\familydefault{\sfdefault}
\RequirePackage[T1]{fontenc}
\RequirePackage{geometry}
\RequirePackage{lastpage} 
\RequirePackage{amsmath}
\RequirePackage{listings} 
\RequirePackage{xcolor}
\RequirePackage{graphicx} % Para imagens (Logo)

% --- Configuração de Margens (3cm todas) ---
\geometry{
    left=3cm,
    top=3cm,
    right=3cm,
    bottom=3cm
}

% --- Configuração de Espaçamentos ---
\setlength{\parskip}{0.2cm} 
\setlength{\parindent}{1.25cm} 
\DoubleSpacing % Espaçamento 1.5 ou duplo conforme solicitado
\setlength{\afterchapskip}{2\baselineskip} % Espaço após capítulos
\setlength{\aftersecskip}{\baselineskip}   % Espaço após seções

% --- Ajuste de Nomes das Listas ---
\addto\captionsbrazil{%
  \renewcommand{\listfigurename}{Lista de Figuras}
  \renewcommand{\listtablename}{Lista de Tabelas}
  \renewcommand{\bibname}{Referências Bibliográficas}
  \renewcommand{\indexname}{Índice}
}

% --- Configuração de Legendas ---
\RequirePackage{caption}
\captionsetup{font=small, labelfont=bf, singlelinecheck=false, justification=centering}

\newcommand{\fontepropria}{
    \fonte{Elaborado pelo autor (\imprimirdata).}
}

% --- Configuração para Códigos com suporte a UTF-8 ---
\definecolor{codegreen}{rgb}{0,0.6,0}
\definecolor{codegray}{rgb}{0.5,0.5,0.5}
\definecolor{codepurple}{rgb}{0.58,0,0.82}
\definecolor{backcolour}{rgb}{0.95,0.95,0.92}

\lstdefinestyle{mystyle}{
    backgroundcolor=\color{backcolour},   
    commentstyle=\color{codegreen},
    keywordstyle=\color{magenta},
    numberstyle=\tiny\color{codegray},
    stringstyle=\color{codepurple},
    basicstyle=\ttfamily\footnotesize, 
    breakatwhitespace=false,         
    breaklines=true,                 
    captionpos=t,                    
    keepspaces=true,                 
    numbers=left,                    
    numbersep=5pt,                  
    showspaces=false,                
    showstringspaces=false,
    showtabs=false,                  
    tabsize=2,
    inputencoding=utf8,
    extendedchars=true,
    literate={á}{{\'a}}1 {ã}{{\~a}}1 {é}{{\'e}}1 {ê}{{\^e}}1 {í}{{\'i}}1 {ó}{{\'o}}1 {õ}{{\~o}}1 {ú}{{\'u}}1 {ç}{{\c{c}}}1 {Á}{{\'A}}1 {Ã}{{\~A}}1 {É}{{\'E}}1 {Ê}{{\^E}}1 {Í}{{\'I}}1 {Ó}{{\'O}}1 {Õ}{{\~O}}1 {Ú}{{\'U}}1 {Ç}{{\c{C}}}1
}
\lstset{style=mystyle}

% -- Customização da Capa ---
\renewcommand{\imprimircapa}{%
  \begin{capa}%
    \noindent
    \begin{minipage}[t]{0.15\textwidth}
      \includegraphics[width=2.5cm]{imagens/logo_ifsp.jpeg}
    \end{minipage}
    \begin{minipage}[t]{0.8\textwidth}
      \vspace{0.2cm}
      \textbf{\textsf{INSTITUTO FEDERAL}}\\
      \textsf{São Paulo}\\
      \textsf{Câmpus Jacareí}
    \end{minipage}

    \vfill
    \begin{center}
      {\ABNTEXchapterfont\Large\bfseries\MakeUppercase{\imprimirtitulo}}
    \end{center}
    \vfill

    \begin{flushright}
      {\large\imprimirautor}
    \end{flushright}

    \vfill
    \begin{center}
      IFSP\\
      Jacareí\\
      \imprimirdata
    \end{center}
  \end{capa}
}

% -- Customização da Folha de Rosto ---
\makeatletter
\renewcommand{\folhaderostocontent}{
  \noindent
  \begin{minipage}[t]{0.15\textwidth}
    \includegraphics[width=2.5cm]{imagens/logo_ifsp.jpeg}
  \end{minipage}
  \begin{minipage}[t]{0.8\textwidth}
    \vspace{0.2cm}
    \textbf{\textsf{INSTITUTO FEDERAL}}\\
    \textsf{São Paulo}\\
    \textsf{Câmpus Jacareí}
  \end{minipage}

  \begin{center}
    \vspace{2cm}
    {\ABNTEXchapterfont\Large\bfseries\MakeUppercase{\imprimirtitulo}}
    \vspace*{\fill}
  \end{center}

  \begin{flushright}
    {\large\imprimirautor}
  \end{flushright}

  \begin{center}
    \abntex@ifnotempty{\imprimirpreambulo}{%
      \hspace{.45\textwidth}
      \begin{minipage}{.5\textwidth}
      \SingleSpacing
      \imprimirpreambulo
      \end{minipage}%
      \vspace*{\fill}
    }%

    \vspace*{\fill}
    IFSP\\
    Jacareí\\
    \imprimirdata
    \vspace*{1cm}
  \end{center}
}
\makeatother

% --- Referências ---
\let\oldpretextual\pretextual
\renewcommand{\pretextual}{%
  \oldpretextual%
  \pagenumbering{arabic}%
  \pagestyle{plain}%
  \aliaspagestyle{chapter}{plain}%
}

\let\oldtextual\textual
\renewcommand{\textual}{%
  \oldtextual%
  \pagestyle{plain}%
  \aliaspagestyle{chapter}{plain}%
}