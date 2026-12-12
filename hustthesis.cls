%% hustthesis.cls -- HUST doctoral dissertation / summary / collection (English)
%% Implements: "Guidelines for presenting the dissertation, the dissertation summary
%% and the collection of published works" (Training Department, HUST) + 3 cover appendices.
%% Compile with XeLaTeX + Biber.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hustthesis}[2026/01/01 HUST doctoral dissertation template]

\newif\ifhust@summary \hust@summaryfalse
\newif\ifhust@chapname \hust@chapnamefalse
\DeclareOption{summary}{\hust@summarytrue}   % A5 140x210 mm, 11pt, 2 cm margins
\DeclareOption{chapter}{\hust@chapnametrue}  % headings read "Chapter 1." instead of "1."
\ProcessOptions\relax
\LoadClass[oneside,openany,12pt]{book}

\RequirePackage{iftex}
\ifXeTeX\else\ClassError{hustthesis}{This class needs XeLaTeX}{Run: latexmk -xelatex main.tex}\fi
\RequirePackage{etoolbox}
\RequirePackage{amsmath,amsthm}
\theoremstyle{plain}
\newtheorem{proposition}{Proposition}[chapter]
\RequirePackage{graphicx,booktabs,array,indentfirst,multirow,adjustbox}
\RequirePackage{enumitem}
\RequirePackage[english]{babel}
\RequirePackage{csquotes}

%% ---------------------------------------------------------------- page geometry
\ifhust@summary
  \RequirePackage[paperwidth=140mm,paperheight=210mm,margin=2cm]{geometry}
  \newcommand\hust@fs{11}   \newcommand\hust@bl{14}
  \newcommand\hust@capfs{10}
  \newlength\hust@bo \setlength\hust@bo{6mm}
\else
  \RequirePackage[a4paper,left=3cm,right=2.5cm,top=2.5cm,bottom=2.5cm]{geometry}
  \newcommand\hust@fs{13}   \newcommand\hust@bl{18}   % body Times New Roman 13, line pitch 18 pt
  \newcommand\hust@capfs{12}
  \newlength\hust@bo \setlength\hust@bo{10mm}
\fi
\setlength\parindent{1cm}
\setlength\parskip{0pt}
\setlength\emergencystretch{3em}   % avoids words sticking out into the margin
\setlength\headheight{14pt}

%% ---------------------------------------------------------------- fonts
\RequirePackage{fontspec}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{\setsansfont{TeX Gyre Heros}}
\IfFontExistsTF{Courier New}{\setmonofont{Courier New}}{\setmonofont{TeX Gyre Cursor}}

\RequirePackage{unicode-math}   % math glyphs in any size; also replaces amssymb
% by FILE name: XeTeX on macOS cannot find TeX fonts by family name
\IfFontExistsTF{texgyretermes-math.otf}{\setmathfont{texgyretermes-math.otf}}{\setmathfont{latinmodern-math.otf}}

\renewcommand\normalsize{%
  \@setfontsize\normalsize{\hust@fs\p@}{\hust@bl\p@}%
  \abovedisplayskip 10\p@ \@plus2\p@ \@minus5\p@
  \abovedisplayshortskip \z@ \@plus3\p@
  \belowdisplayshortskip 6\p@ \@plus3\p@ \@minus3\p@
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI}
\ifhust@summary
  \renewcommand\small{\@setfontsize\small{10\p@}{12.5\p@}\def\@listi{\leftmargin\leftmargini\topsep 3\p@ \parsep 0\p@ \itemsep 0\p@}}
  \renewcommand\footnotesize{\@setfontsize\footnotesize{9\p@}{11\p@}}
  \renewcommand\large{\@setfontsize\large{12\p@}{15\p@}}
  \renewcommand\Large{\@setfontsize\Large{14\p@}{17\p@}}
  \renewcommand\LARGE{\@setfontsize\LARGE{16\p@}{19\p@}}
\else
  \renewcommand\small{\@setfontsize\small{11.5\p@}{15\p@}\def\@listi{\leftmargin\leftmargini\topsep 4\p@ \parsep 0\p@ \itemsep 0\p@}}
  \renewcommand\footnotesize{\@setfontsize\footnotesize{11\p@}{14\p@}}
  \renewcommand\large{\@setfontsize\large{14\p@}{18\p@}}
  \renewcommand\Large{\@setfontsize\Large{16\p@}{20\p@}}
  \renewcommand\LARGE{\@setfontsize\LARGE{18\p@}{22\p@}}
\fi

%% ---------------------------------------------------------------- headings
%% Chapter: Arial 16 bold, centred, upper case; "CHAPTER 1." with class option [chapter], else "1." (no Roman numerals).
%% Section (1.1): Arial 14 bold.  Sub-section (1.1.1): Arial 13 bold.
%% Sub-sub-section (1.1.1.1): Arial 13 regular italic.  At most 4 number groups.
\RequirePackage{titlesec}
\newcommand\hust@chapfont{\centering\sffamily\bfseries\fontsize{16}{20}\selectfont}
\newcommand\hust@secfont{\sffamily\bfseries\fontsize{14}{18}\selectfont}
\newcommand\hust@subfont{\sffamily\bfseries\fontsize{13}{17}\selectfont}
\newcommand\hust@subsubfont{\sffamily\mdseries\itshape\fontsize{13}{17}\selectfont}
\newcommand\hust@chaplabel{\ifhust@chapname\chaptername~\fi\thechapter.}
\titleformat{\chapter}[block]{\hust@chapfont}{\MakeUppercase{\hust@chaplabel}}{0.4em}{\MakeUppercase}
\titlespacing*{\chapter}{0pt}{0pt}{24pt}
\titleformat{\section}{\hust@secfont}{\thesection}{0.6em}{}
\titlespacing*{\section}{0pt}{14pt plus 2pt minus 2pt}{6pt plus 1pt}
\titleformat{\subsection}{\hust@subfont}{\thesubsection}{0.6em}{}
\titlespacing*{\subsection}{0pt}{10pt plus 2pt minus 2pt}{4pt plus 1pt}
\titleformat{\subsubsection}{\hust@subsubfont}{\thesubsubsection}{0.6em}{}
\titlespacing*{\subsubsection}{0pt}{8pt plus 2pt minus 2pt}{3pt plus 1pt}
\setcounter{secnumdepth}{3}   % numbers down to 4 groups (1.1.1.1); never 5
\setcounter{tocdepth}{3}

% Appendix headings read "Appendix A."
\apptocmd{\appendix}{\renewcommand\hust@chaplabel{\appendixname~\thechapter.}}{}{}

% Unnumbered chapter that also appears in the table of contents
\newcommand\frontchapter[1]{\clearpage\phantomsection
  \addcontentsline{toc}{chapter}{#1}\chapter*{#1}}

%% ---------------------------------------------------------------- numbering
\numberwithin{equation}{chapter}   % (2.15) = 15th equation of chapter 2, flush right
% figures / tables are numbered per chapter by the book class: Figure 1.2, Table 3.5

%% ---------------------------------------------------------------- captions
%% Times New Roman 12 italic; table caption ABOVE the table, figure caption BELOW the figure.
\RequirePackage{caption}
\DeclareCaptionFont{hust}{\fontsize{\hust@capfs}{\numexpr\hust@capfs+3\relax}\selectfont}
\captionsetup{font={hust,it},labelsep=period}
\captionsetup[table]{position=above}
\captionsetup[figure]{position=below}
%% algorithms: caption above, numbered per chapter (Algorithm 2.1), small type
\RequirePackage{algorithm}
\RequirePackage[noend]{algpseudocode}
\numberwithin{algorithm}{chapter}
\captionsetup[algorithm]{position=above}
\renewcommand\ALG@beginalgorithmic{\small}

%% ---------------------------------------------------------------- page footer
\RequirePackage{fancyhdr}
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thepage}%
  \renewcommand\headrulewidth{0pt}\renewcommand\footrulewidth{0pt}}
\pagestyle{plain}

%% ---------------------------------------------------------------- table of contents / lists
\RequirePackage{titletoc}
\contentsmargin{2em}
\ifhust@chapname
  \titlecontents{chapter}[0pt]{\addvspace{6pt}\bfseries}%
    {\MakeUppercase{\chaptername}~\thecontentslabel.\ \MakeUppercase}{\MakeUppercase}%
    {\hfill\contentspage}
\else
  \titlecontents{chapter}[2em]{\addvspace{6pt}\bfseries}%
    {\contentslabel[\thecontentslabel.]{2em}\MakeUppercase}{\hspace*{-2em}\MakeUppercase}%
    {\hfill\contentspage}
\fi
\titlecontents{section}[4.5em]{}{\contentslabel{2.5em}}{\hspace*{-2.5em}}%
  {\nobreak\titlerule*[.5pc]{.}\contentspage}
\titlecontents{subsection}[8em]{}{\contentslabel{3.5em}}{\hspace*{-3.5em}}%
  {\nobreak\titlerule*[.5pc]{.}\contentspage}
\titlecontents{subsubsection}[12.5em]{}{\contentslabel{4.5em}}{\hspace*{-4.5em}}%
  {\nobreak\titlerule*[.5pc]{.}\contentspage}
\titlecontents{figure}[6.5em]{}{\contentslabel[Figure~\thecontentslabel]{6.5em}}{\hspace*{-6.5em}}%
  {\nobreak\titlerule*[.5pc]{.}\contentspage}
\titlecontents{table}[6em]{}{\contentslabel[Table~\thecontentslabel]{6em}}{\hspace*{-6em}}%
  {\nobreak\titlerule*[.5pc]{.}\contentspage}
\addto\captionsenglish{%
  \renewcommand\contentsname{Table of Contents}%
  \renewcommand\listfigurename{List of Figures}%
  \renewcommand\listtablename{List of Tables}%
  \renewcommand\bibname{References}}

%% ---------------------------------------------------------------- lists of publications
\newlist{publications}{enumerate}{1}
\setlist[publications]{label={[P\arabic*]},leftmargin=3em,labelsep=0.5em,itemsep=6pt,topsep=6pt}

%% ---------------------------------------------------------------- cover border (double line)
\RequirePackage{eso-pic}
\newcommand\hustborder{%
  \AddToShipoutPictureBG*{\AtPageLowerLeft{%
    \hspace*{\hust@bo}\raisebox{\hust@bo}{%
      \fboxsep=1.1mm \fboxrule=1.5pt
      \fbox{\fboxsep=0pt \fboxrule=0.5pt
        \fbox{\rule{0pt}{\dimexpr\paperheight-2\hust@bo-2.2mm-4pt\relax}%
              \rule{\dimexpr\paperwidth-2\hust@bo-2.2mm-4pt\relax}{0pt}}}}}}}

%% ---------------------------------------------------------------- references (numeric, order of first citation)
%% Authors (year), "Title", Journal/Publisher, ...   -- only the title is italic.
\RequirePackage[backend=biber,style=numeric,sorting=none,maxnames=99,minnames=99,
  maxbibnames=99,minbibnames=99,maxcitenames=2,mincitenames=1,natbib=true,giveninits=true,doi=false,isbn=false,url=false,
  eprint=false]{biblatex}
\DeclareNameAlias{default}{given-family}
\DeclareDelimFormat{multinamedelim}{\addcomma\space}
\DeclareDelimFormat{finalnamedelim}{\addcomma\space}
\DeclareDelimFormat[textcite]{finalnamedelim}{\addspace\bibstring{and}\space}   % \citet: "A and B [1]", "A et al. [1]"
\renewcommand*{\bibinitperiod}{.}
\renewcommand*{\bibinitdelim}{}
%% only the title is italic (the type-specific formats of biblatex must be overridden too)
\DeclareFieldFormat{title}{\mkbibquote{\mkbibemph{#1}}}
\DeclareFieldFormat[article,book,inbook,incollection,inproceedings,proceedings,misc,online,report,thesis,unpublished,manual,booklet,patent,collection]{title}{\mkbibquote{\mkbibemph{#1}}}
\DeclareFieldFormat{journaltitle}{#1}
\DeclareFieldFormat{booktitle}{#1}
\DeclareFieldFormat{volume}{Vol.~#1}
\DeclareFieldFormat{number}{No.~#1}
\DeclareFieldFormat[article]{volume}{Vol.~#1}   % article entries use their own volume/number formats
\DeclareFieldFormat[article]{number}{No.~#1}
\DeclareFieldFormat{pages}{pp.~#1}
\newbibmacro*{hust:names}{\ifnameundef{author}{\printnames{editor}}{\printnames{author}}}
\newcommand*\hust@driver{%
  \usebibmacro{bibindex}\usebibmacro{begentry}%
  \usebibmacro{hust:names}%
  \setunit{\addspace}\printtext[parens]{\printfield{year}}%
  \setunit*{\addcomma\space}\printfield{title}%
  \setunit*{\addcomma\space}\printfield{journaltitle}%
  \setunit*{\addcomma\space}\printfield{booktitle}%
  \setunit*{\addcomma\space}\printfield{volume}%
  \setunit*{\addcomma\space}\printfield{number}%
  \setunit*{\addcomma\space}\printfield{pages}%
  \setunit*{\addcomma\space}\printlist{institution}%
  \setunit*{\addcomma\space}\printlist{publisher}%
  \setunit*{\addcomma\space}\printlist{location}%
  \finentry}
\newcommand*\hust@decldriver[1]{\DeclareBibliographyDriver{#1}{\hust@driver}}
\forcsvlist{\hust@decldriver}{article,book,inbook,incollection,inproceedings,proceedings,%
  misc,online,report,thesis,unpublished,manual,booklet,patent,collection}
\defbibheading{bibliography}[\bibname]{\frontchapter{References}}

%% ---------------------------------------------------------------- float placement (avoid pages left mostly empty)
\renewcommand\topfraction{0.9}\renewcommand\bottomfraction{0.8}
\renewcommand\textfraction{0.1}\renewcommand\floatpagefraction{0.75}
\setcounter{topnumber}{3}\setcounter{bottomnumber}{3}\setcounter{totalnumber}{6}
\setlength{\textfloatsep}{12pt plus 2pt minus 4pt}
\setlength{\floatsep}{10pt plus 2pt minus 2pt}
\setlength{\intextsep}{10pt plus 2pt minus 2pt}

%% ---------------------------------------------------------------- hyperlinks (black, print friendly)
\RequirePackage[hidelinks,unicode,bookmarksnumbered]{hyperref}

\endinput
