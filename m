From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 15 Sep 2015 17:36:55 +0000
Message-ID: <287.c140476083@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-140476083
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I seem to need more hand-holding. How should I debug this?

```
Running 'latex  -recorder  "thesis.tex"'
------------
This is pdfTeX, Version 3.14159265-2.6-1.40.16 (TeX Live 2015/NixOS.org) (preloaded format=.latex-wra
pped)
 restricted \write18 enabled.

kpathsea: Running mktexfmt .latex-wrapped.fmt
mktexfmt: mktexfmt is using the following fmtutil.cnf files (in precedence order):
mktexfmt:   /nix/store/ash5lc6xvrj0gqb5snd9yw714ri984l5-texlive-combined-2015/share/texmf/web2c/fmtut
il.cnf
mktexfmt: mktexfmt is using the following fmtutil.cnf file for writing changes:
mktexfmt:   /Users/datakurre/.texlive2014/texmf-config/web2c/fmtutil.cnf
mktexfmt [INFO]: Disabled formats: 10
mktexfmt [INFO]: Not selected formats: 46
I can't find the format file `.latex-wrapped.fmt'!
```
