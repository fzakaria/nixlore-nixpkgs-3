From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 12:33:07 +0000
Message-ID: <287.c138546093@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138546093
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to compile a simple document trying to fix XeLaTeX fonts problem and ran into this:

```
 /tmp  ~/nixpkgs/result/bin/xelatex test.tex 
This is XeTeX, Version 3.14159265-2.6-0.99992 (Web2C 2015/NixOS.org) (preloaded format=xetex)
 restricted \write18 enabled.

kpathsea: Running mktexfmt xetex.fmt
fmtutil [ERROR]: missing command; try fmtutil --help if you need it.
warning: kpathsea: mktexfmt output `fmtutil: fmtutil is using the following fmtutil.cnf files (in precedence order):
fmtutil:   /nix/store/x0v9p0qp1d8xcqmwgdvgcnx3kckbn9x2-texlive-combined-2015/share/texmf/web2c/fmtutil.cnf
fmtutil: fmtutil is using the following fmtutil.cnf file for writing changes:
fmtutil:   /home/abbradar/.texlive2014/texmf-config/web2c/fmtutil.cnf' instead of a filename.
I can't find the format file `xetex.fmt'!
 /tmp  
```

That wasn't the problem before. Any ideas?
