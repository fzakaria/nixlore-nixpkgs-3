From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: fix compatibility with poppler 0.62
Date: Fri, 23 Feb 2018 08:42:00 +0000
Message-ID: <35370.c367945495@nixpkgs.nixlore.dev>
In-Reply-To: <35370@nixpkgs.nixlore.dev>
References: <35370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35370#issuecomment-367945495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35370&attempt_id=35bbb74e-95df-4e13-a1bc-750960dcca1f)

Partial log (click to expand)
```
'/nix/store/z0zm3y1zhjaa72hhpy1ws9f0cv10cagk-texlive-combined-basic-2017/bin/rungs' -> '/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/rungs.tlu'
'/nix/store/z0zm3y1zhjaa72hhpy1ws9f0cv10cagk-texlive-combined-basic-2017/bin/updmap-sys' -> '/nix/store/iyjl1qvcf2l6kaz5wa20mld8bxpayic0-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/z0zm3y1zhjaa72hhpy1ws9f0cv10cagk-texlive-combined-basic-2017/bin/updmap-user' -> '/nix/store/iyjl1qvcf2l6kaz5wa20mld8bxpayic0-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' Warning: unknown shebang '/usr/bin/env texlua' in '/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/rungs.tlu'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
/nix/store/z0zm3y1zhjaa72hhpy1ws9f0cv10cagk-texlive-combined-basic-2017
```
