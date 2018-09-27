From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 16:35:52 +0000
Message-ID: <47426.c425159869@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425159869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=20c8d0ca-a928-460e-8ce3-6c0cf12d1142)

Attempted: texlive.combined.scheme-basic

Partial log (click to expand)
```
'/nix/store/vncacl9y68hk1yxncpzr4vj88s5wgfaf-texlive-combined-basic-2018/bin/updmap-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
/nix/store/nfrbbv9bxf2x1mzmmd38zsn7lq44lvm6-stdenv-darwin/setup: line 1424: mtxrun: command not found
builder for '/nix/store/4bwicghxq69pqjhl7wrfw9frpv290ncp-texlive-combined-basic-2018.drv' failed with exit code 127
error: build of '/nix/store/4bwicghxq69pqjhl7wrfw9frpv290ncp-texlive-combined-basic-2018.drv' failed
```
