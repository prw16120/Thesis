% Author: Rob Ryan, '15 2015/03/26
% Author: Matt McCarthy, '17 2017/11/30
\ProvidesClass{cnu_thesis}[PCSE Thesis LaTeX Template]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}} % Takes options given to cnu_thesis and passes them to article
\ProcessOptions \relax                                       % Has to do with accepting options and passing to report

\LoadClass{report}                                           % cnu_thesis is a derivitive of the report class
\NeedsTeXFormat{LaTeX2e}                                     % Required format

\RequirePackage{amsmath}                                     % Formulas
\RequirePackage{calc}
\RequirePackage{setspace}                                    % \doublespacing command
\RequirePackage[top=1in,bottom=1in,left=1.6in,right=1.1in,asymmetric]{geometry} % Margins
\RequirePackage{tabularx}                                    % Tables
\RequirePackage[titles]{tocloft}                             % Table of Contents (ToC)
\RequirePackage[titletoc]{appendix}
\RequirePackage{xparse}
\RequirePackage{indentfirst}                                 % Indents the first paragraph of a section
\RequirePackage[hyphens]{url}                                % allows breaks at hyphens in urls
\RequirePackage{graphicx}                                    % For tables
\RequirePackage[figuresright]{rotating}                      % For sideways figures
\RequirePackage{float}                                       % For images to do what I tell them
\RequirePackage{sectsty}                                     % Allows for Section and Chapter formatting changes
\RequirePackage[utf8]{inputenc}                              % To read utf8 files
\RequirePackage[style=phys, natbib=true, backend=biber, language=american]{biblatex} % For AIP bibliography
\RequirePackage{lmodern}                                     % Fixes font size warnings
\RequirePackage{titlesec}

\RequirePackage{chngcntr}
\counterwithout{figure}{chapter}

\floatstyle{plaintop}
\restylefloat{table}

\setlength\parindent{0pt}                                    % Removes the indent at the beginning of a paragraph
\hyphenpenalty=9999                                          % Hyphenate words only when very necessary
\exhyphenpenalty=9999                                        % Break hyphenated words accross lines only when very necessary
\graphicspath{\graphicsPath}                                 % The path to where all your graphics are saved
\setlength{\intextsep}{1.5\baselineskip}                     % Sets space above and below floats
\setlength{\belowcaptionskip}{0pt}                           % Sets space below float captions
\setlength{\abovecaptionskip}{0pt}                           % Sets space above float captions
\allsectionsfont{\centering\normalsize\bfseries}             % Centers Section Chapter headings

\newcommand*{\noaddvspace}{\renewcommand*{\addvspace}[1]{}}
\addtocontents{lof}{\protect\noaddvspace}

\def\abstractText{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash abstractText\{Place your abstract here\}
    \tiny in your preamble to auto generate this text.
}
\def\dedicationText{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash dedicationText\{Place your dedication here\}
    \tiny in your preamble to auto generate this text.
}
\def\acknowledgementText{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash acknowledgementText\{Place your acknowledgement here\}
    \tiny in your preamble to auto generate this text.
}
\def\title{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash acknowledgementText\{Place your acknowledgement here\}
    \tiny in your preamble to auto generate this text.
}
\def\author{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash author\{Place your name here\}
    \tiny in your preamble to auto generate this text.
}
\def\advisor{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash advisor\{Place your advisor's name here\}
    \tiny in your preamble to auto generate this text.
}
\def\advisorTitle{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash advisorTitle\{Place your advisor's title here\}
    \tiny in your preamble to auto generate this text.
}
\def\committeeOne{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash committeeOne\{Place your members' name here\}
    \tiny in your preamble to auto generate this text.
}
\def\committeeTwo{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash committeeTwo\{Place your members' name here\}
    \tiny in your preamble to auto generate this text.
}
\def\committeeThree{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash committeeThree\{Place your members' name here\}
    \tiny in your preamble to auto generate this text.
}
\def\committeeFour{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash committeeFour\{Place your members' name here\}
    \tiny in your preamble to auto generate this text.
}
\def\degree{Master of Science}
\def\year{
    \tiny Place:
    \tiny   \textbackslash def\textbackslash year\{Place year here\}
    \tiny in your preamble to auto generate this text.
}
% Standard CNU bolier plate statement
\def\boilerplate{Thesis submitted to the Graduate Faculty of\\Christopher Newport University in partial\\fulfillment of the requirements\\for the degree of}

% Abstract
\newcommand{\makeAbstract}{
    \thispagestyle{empty}
    \section*{ABSTRACT} {
        \setlength{\tabcolsep}{10pt} % Spacing between columns
        \renewcommand{\arraystretch}{2.5}
        \begin{tabularx}{0.995\textwidth}{@{}l X@{}}
            Title of Thesis:        & \title\\
            Degree Candidate:       & \author\\
            Degree and Year:        & \degree, \year\\
            Thesis Directed By:	& \advisor, \advisorTitle
        \end{tabularx}

        \vspace{2cm}

        \doublespacing
        \abstractText

        \singlespacing
        \clearpage
    }
}

% Title
\newcommand{\makeTitlePage}{
    \begin{minipage}{\linewidth}
    \newlength{\titleSpacing}
    \thispagestyle{empty}
    \begin{large}
    \fontsize{11}{12}\selectfont
    \begin{center}
        \vspace*{1.5cm}
        \textbf{\MakeUppercase{\title}}\\
        \vspace{0.7cm}
        by\\
        \vspace{0.7cm}
        \author\\
        \vspace{1.4cm}
        \boilerplate\\
        \degree\\
        \year
    \end{center}

        \vspace*{5cm}

        Approved:\\[1.5em]
        \@committee
    \end{large}

    \end{minipage}
    \clearpage
}

% Adjust for committee
\newcommand{\@committee}{
    \begin{minipage}{0.9\linewidth}
        \setlength{\tabcolsep}{20pt}
        \renewcommand{\arraystretch}{2.5}
        \begin{tabular}{l@{\hspace{0.5cm}}p{8.5cm}@{}}

        \advisor , Chair \uppercase{&}\hrulefill\\[1.5em]
        \committeeOne    \uppercase{&}\hrulefill\\[1.5em]
        \committeeTwo    \uppercase{&}\hrulefill
        \ifnum\numberOfCommittee=4
            \\[1.5em]
            \committeeThree  \uppercase{&}\hrulefill
        \else
        \fi
        \ifnum\numberOfCommittee=5
            \\[1.5em]
            \committeeThree  \uppercase{&}\hrulefill
            \\[1.5em]
            \committeeFour   \uppercase{&}\hrulefill
        \else
        \fi
        \end{tabular}
    \end{minipage}
}

% Copyright
\newcommand{\makeCopyright}{
    \clearpage
    \thispagestyle{empty}
    \vspace*{\fill}
    \begin{minipage}{\textwidth}
        \begin{center}
            \doublespacing % Applies double spacing to the document
            Copyright by \author \ \year\\
            All Rights Reserved
        \end{center}
    \end{minipage}

    \vfill
    \clearpage
}

% Dedication
\newcommand{\makeDedication}{
    \clearpage
    \section*{DEDICATION}
    \doublespacing % Applies double spacing to the document
    \dedicationText
    \clearpage
}

% Acknowledgements
\newcommand{\makeAcknowledgements}{
    \clearpage
    \section*{ACKNOWLEDGEMENTS}
    \doublespacing % Applies double spacing to the document
    \acknowledgementText
    \clearpage
}

% Table of Contents
\newcommand{\makeTableOfContents}{
    \singlespacing                                               % Applies double spacing to the document
    \makeatletter
    \renewcommand\@tocrmarg{3em}                                 % Slightly increases the space between toc, lof, and lof listing and page number
    \makeatother
    \renewcommand\contentsname{TABLE OF CONTENTS}                % Changes Table of Contents (ToC) title
    %\renewcommand\contentsname{Table of Contents}                 % Changes Table of Contents (ToC) title
    % \addtocontents{toc}{}
    % \addtocontents{toc}{\vspace*{1em}}
    % \addtocontents{toc}{\contentsline{}{}{\bigskip}}                   % Add space after ToC Title
    % \addtocontents{toc}{\contentsline{}{Section  Page}{} }
    \cftaddtitleline{toc}{chapter}{\bfseries Section}{\bfseries Page}
    \renewcommand{\cfttoctitlefont}{\hfil \bfseries \normalsize} % Fixes font
    % \addtocontents{toc}{\xcftpagenumberson{section}}             % Makes page numbers for sections on
    \tableofcontents                                             % Makes the To
    % \addtocontents{toc}{\xcftpagenumbersoff{section}}            % Turns section numbers off again
    \clearpage                                                   % Clears the page
}

% List of Figures
\newcommand{\makeListOfFigures}{
    \renewcommand{\cftfigaftersnum}{.}
    \renewcommand\listfigurename{LIST OF FIGURES}
    \renewcommand{\cftloftitlefont}{\hfil \bfseries \normalsize} % Fixes font
    \setlength\cftbeforefigskip{\cftbeforesecskip}               % Adds space after each listing
    % \addtocontents{toc}{\xcftpagenumberson{section}}             % Turns section numbers on again
    % \addcontentsline{toc}{section}{List of Figures}              % Adds List of Figures (LoF)
    % \renewcommand\cftafterloftitle{\\ \bigskip                   % Add space after LoF Title
    %
    % Number \hfill Page}                                          % Number/Page Header after title in ToC
    \cftaddtitleline{lof}{chapter}{\bfseries Number}{\bfseries Page}
    \listoffigures                                               % Adds LoF
    % \addtocontents{toc}{\xcftpagenumbersoff{section}}            % Turns section numbers off again
    \clearpage                                                   % Clears the page
}

% List of Tables
\newcommand{\makeListOfTables}{
    \renewcommand{\cfttabaftersnum}{.}
    \renewcommand\listtablename{LIST OF TABLES}
    \renewcommand{\cftlottitlefont}{\hfil \bfseries \normalsize} % Fixes font
    \setlength\cftbeforetabskip{\cftbeforesecskip}               % Adds space after each listing
    % \addtocontents{toc}{\xcftpagenumberson{section}}             % Turns section numbers on again
    % \addcontentsline{toc}{section}{List of Tables}               % Adds List of Tables (LoT) to ToC
    \renewcommand\cftafterlottitle{\\ \bigskip                   % Add space after LoT Title

    Number \hfill Page}                                          % Number/Page Header after title in ToC
    \listoftables                                                % Adds LoT
    % \addtocontents{toc}{\xcftpagenumbersoff{section}}            % Turns section numbers off again
    \clearpage                                                   % Clears the page
}
% Counter for Chapter's roman numerals
\newcounter{app}
\renewcommand{\theapp}{\Alph{app}} % Make counter display in capitol letters
% Add appendix
\newcommand{\addAppendix}[2]{
    \addtocontents{toc}{\xcftpagenumberson{chapter}}        % Turns section numbers on again
    \refstepcounter{app}
    \addcontentsline{toc}{chapter}{Appendix \Alph{app}: #2}
    \chapter*{Appendix \Alph{app}: #2}\label{app:#2} {
        \input{#1}
    }
    \include{#1}
    \clearpage                                              % Clears the page
}
% Create an appendix chapter
\newcommand{\appendixChapter}[1]{
    \addtocontents{toc}{\xcftpagenumberson{chapter}}        % Turns section numbers on again
    \refstepcounter{app}
    \chapter*{Appendix \Alph{app}: #1}\label{app:#1}
    \addcontentsline{toc}{chapter}{Appendix \Alph{app}: #1}
    % \clearpage                                              % Clears the page
}

% Bibliography
\newcommand{\makeBibliography}{

    \setlength\bibitemsep{\bigskipamount}             % Double space between listings in bibliography
    % \addtocontents{toc}{\xcftpagenumberson{section}}  % Add the bibliography to the ToC
    % \addcontentsline{toc}{section}{Literature Cited}  % Call the bibliography Literature Cited in the ToC
    \addcontentsline{toc}{chapter}{Literature Cited}
    \renewcommand{\bibname}{LITERATURE CITED}         % Changes bibliography page title

    \singlespacing
    \printbibliography
}

% Counter for Chapter's roman numerals
% \newcounter{ChapterCounter}

% Make a new chapter that is in the Table of Contents
\newcommand{\thesisChapter}[1]{
    % \clearpage
    % \stepcounter{ChapterCounter}
    % \section*{CHAPTER \Roman{ChapterCounter}:\\\MakeUppercase{#1}}
    % \addcontentsline{toc}{section}{Chapter \Roman{ChapterCounter} #1}


    \chapter{\MakeUppercase{#1}}
}

% Make a new section that is in the Table of Contents
\newcommand{\thesisSection}[1]{
    % \subsection*{#1}
    % \addcontentsline{toc}{subsection}{#1}
    \section{#1}
}

% Make a new section that is in the Table of Contents
\newcommand{\thesisSubsection}[1]{
    % \subsection*{#1}
    % \addcontentsline{toc}{subsection}{#1}
    \subsection{#1}
}

% Make a new section that is in the Table of Contents
\newcommand{\thesisSubsubsection}[1]{
    % \subsection*{#1}
    % \addcontentsline{toc}{subsection}{#1}
    \subsubsection{#1}
}

% Citation Needed Flag
\newcommand{\citeneeded}{$^{[CITATION NEEDED]}$}

% Create a blank page
\newcommand{\blankpage}{\clearpage\thispagestyle{empty}\mbox{}\newpage}

% Reference Figures, Tables, Equations, Chapters, Sections, or Appendicies
\newcommand{\fref}[1]{Figure~\ref{#1}}
\newcommand{\tref}[1]{Table~\ref{#1}}
\newcommand{\eref}[1]{Equation~\ref{#1}}
\newcommand{\cref}[1]{Chapter~\ref{#1}}
\newcommand{\sref}[1]{Section~\ref{#1}}
\newcommand{\aref}[1]{Appendix~\ref{#1}}

\titleformat{\chapter}[display]
    {\normalfont\bfseries\centering}{\chaptertitlename\ \thechapter}{20pt}{\large}
\titlespacing*{\chapter}{0pt}{-1em}{40pt}

\renewcommand{\cftdot}{}                                      % No dots in table of contents
\renewcommand{\cftsecfont}{\mdseries}                         % Makes section ``chapter'' heading not bold in Table of Contents
\renewcommand{\cftsecpagefont}{\mdseries}                     % Makes section ``chapter'' page numbers not bold in Table of Contents
\renewcommand{\thechapter}{\Roman{chapter}}                   % Roman numerals for chapters
\renewcommand{\thesection}{\arabic{section}}                  % Arabic numerals for sections
\renewcommand{\thesubsection}{\thesection.\Roman{subsection}} % Roman numerals for subsections
\renewcommand{\cftchappresnum}{\bfseries Chapter\;}
\renewcommand\cftchapaftersnum{:}
\addtolength\cftchapnumwidth{\widthof{\bfseries Chapter\;\;\;}}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftbeforeloftitleskip}{0pt}
\setlength{\cftbeforelottitleskip}{0pt}
\doublehyphendemerits=10000                                   % No consecutive line hyphens.
\brokenpenalty=10000                                          % No broken words across columns/pages.
\widowpenalty=9999                                            % Almost no widows at bottom of page.
\clubpenalty=9999                                             % Almost no orphans at top of page.
\interfootnotelinepenalty=9999                                % Almost never break footnotes.

% Ton of commands to turn page numbers on and off to satisfy CNU's style definition
\ExplSyntaxOn
% A table of equivalents: \cftchapname (=chapter) -> chap and so on
\prop_new:N \g_cft_names_prop
\cs_generate_variant:Nn \prop_gput:Nnn { Nv }
\clist_map_inline:nn {chap,sec,subsec,subsubsec,para,subpara,fig,subfig,tab,subtab} {
  \prop_gput:Nvn \g_cft_names_prop { cft#1name } { #1 }
 }
\NewDocumentCommand{\xcftpagenumbersoff}{m} {
  \clist_map_inline:nn { #1 } { \cft_pagenumbersoff:n { ##1 } }
 }
% \cftpagenumbersoff is a gigantic sequence of \ifx, using \@cftpnumoff
% If the argument is section, it is compared to all known \cftXname commands
% and action is taken; with a property list it's easier
% First we store a copy of \@cftpnumoff
\cs_set_eq:Nc \cft_pnumoff:n { @cftpnumoff }
% We also define a variant that does complete expansion
\cs_generate_variant:Nn \cft_pnumoff:n { x }
\cs_new_protected:Npn \cft_pagenumbersoff:n #1 {
  \prop_if_in:NnTF \g_cft_names_prop { #1 } {% if the argument is in the table, we get from it the abbreviation (chapter->chap)
    \cft_pnumoff:x { \prop_item:Nn \g_cft_names_prop { #1 } }
   } {% otherwise we use directly the argument
    \cft_pnumoff:n { #1 }
   }
 }
\NewDocumentCommand{\xcftpagenumberson}{m} {
  \clist_map_inline:nn { #1 } { \cft_pagenumberson:n { ##1 } }
 }
\cs_set_eq:Nc \cft_pnumon:n { @cftpnumon }
\cs_generate_variant:Nn \cft_pnumon:n { x }
\cs_new_protected:Npn \cft_pagenumberson:n #1 {
  \prop_if_in:NnTF \g_cft_names_prop { #1 } {
    \cft_pnumon:x { \prop_item:Nn \g_cft_names_prop { #1 } }
   } {
    \cft_pnumon:n { #1 }
   }
 }
\ExplSyntaxOff

