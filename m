From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.10 -> 2.0.11
Date: Sun, 25 Feb 2018 21:28:47 +0000
Message-ID: <35574.c368346355@nixpkgs.nixlore.dev>
In-Reply-To: <35574@nixpkgs.nixlore.dev>
References: <35574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35574#issuecomment-368346355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35574&attempt_id=31d66a03-b7f7-4d3d-8d29-a6cf7d841b13)

Partial log (click to expand)
```
/private/tmp/nix-build-browserpass-2.0.11.drv-0/go /private/tmp/nix-build-browserpass-2.0.11.drv-0
/private/tmp/nix-build-browserpass-2.0.11.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjrq26xgwyywwy1p1k1bv4v579fxzvxp-browserpass-2.0.11-bin/lib  /nix/store/jjrq26xgwyywwy1p1k1bv4v579fxzvxp-browserpass-2.0.11-bin/bin
patching script interpreter paths in /nix/store/jjrq26xgwyywwy1p1k1bv4v579fxzvxp-browserpass-2.0.11-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jyqnrj77c4h2k13l5x8xsm1ybbmxm9cr-browserpass-2.0.11
/nix/store/jyqnrj77c4h2k13l5x8xsm1ybbmxm9cr-browserpass-2.0.11/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/jjrq26xgwyywwy1p1k1bv4v579fxzvxp-browserpass-2.0.11-bin
```
