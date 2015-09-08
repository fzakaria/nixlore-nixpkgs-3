From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 16:08:11 +0000
Message-ID: <287.c138614379@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138614379
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `hyphen-ancientgreek` things look even more strange:
```
 /tmp  ~/nixpkgs/result/bin/latex test.tex  
This is pdfTeX, Version 3.14159265-2.6-1.40.16 (TeX Live 2015/NixOS.org) (preloaded format=latex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2014/05/01>
Babel <3.9l> and hyphenation patterns for 3 languages loaded.

(/nix/store/jhc9l54b0n14pjs0z1r0df9pxzqygwk1-texlive-combined-2015/share/texmf/
tex/latex/base/article.cls
Document Class: article 2014/09/29 v1.4h Standard LaTeX document class

(/nix/store/jhc9l54b0n14pjs0z1r0df9pxzqygwk1-texlive-combined-2015/share/texmf/
tex/latex/base/size10.clo)) (./test.aux) [1] (./test.aux) )
Output written on test.dvi (1 page, 232 bytes).
Transcript written on test.log.
 /tmp  ~/nixpkgs/result/bin/xelatex test.tex  
This is XeTeX, Version 3.14159265-2.6-0.99992 (Web2C 2015/NixOS.org) (preloaded format=xetex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
! Undefined control sequence.
l.1 \documentclass
                  {article}
?  
```
EDIT: `test.tex` is the above code.
