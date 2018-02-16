From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Fri, 16 Feb 2018 19:37:48 +0000
Message-ID: <35028.c366337369@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366337369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, `fithesis` does not like OTF package of the Math variants and requires `texlive.tex-gyre-math`.
```
tex/latex/unicode-math/unicode-math-table.tex)))kpathsea:make_tex: Invalid fontname `[texgyrepagella-math.otf]/OT', contains '['


!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
! fontspec error: "font-not-found"
!
! The font "texgyrepagella-math" cannot be found.
!
! See the fontspec documentation for further information.
!
! For immediate help type H <return>.
!...............................................

l.117 ...,bold-style=ISO]{texgyrepagella-math.otf}

?
! Emergency stop.
!...............................................

l.117 ...,bold-style=ISO]{texgyrepagella-math.otf}

No pages of output.
Transcript written on 3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.log.
Collected error summary (may duplicate other messages):
  xelatex: Command for 'xelatex' gave return code 1
      Refer to '3bpbqyzchjg759snvaz5zr8dhjy162gz-thesis.log' for details
Latexmk: Use the -f option to force complete processing,
 unless error was exceeding maximum runs of latex/pdflatex.
=== TeX engine is 'XeTeX'
Latexmk: Errors, so I did not complete making targets
```
