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

% -- Customização da Folha de Rosto ---
\makeatletter
\renewcommand{\folhaderostocontent}{

  \includegraphics[width=5cm]{imagens/logo_ifsp.jpeg} \\
  \vspace{0.5cm}

  \begin{center}
    {\ABNTEXchapterfont\bfseries\Large\MakeUppercase{\imprimirtitulo}}
    \vspace*{\fill}
  \end{center}

  \begin{flushright}
    {\ABNTEXchapterfont\large\imprimirautor}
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
    {IFSP} \\
    {\large\imprimirlocal} \\
    {\large\imprimirdata}
    \vspace*{1cm}
  \end{center}
}
\makeatother

% --- Referências ---
\let\oldtextual\textual
\renewcommand{\textual}{%
  \oldtextual%
  \pagestyle{simple}%
  \aliaspagestyle{chapter}{simple}%
}