From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: 0.12.2 -> 1.0.0
Date: Mon, 26 Feb 2018 04:20:47 +0000
Message-ID: <35610.c368386280@nixpkgs.nixlore.dev>
In-Reply-To: <35610@nixpkgs.nixlore.dev>
References: <35610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35610#issuecomment-368386280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35610&attempt_id=e0169eb8-b6ee-4bc2-af2a-0214a3a37bed)

Partial log (click to expand)
```
/private/tmp/nix-build-delve-1.0.0.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8qfr2ndhh6vi1b309ac45q2g7j6jdyk-delve-1.0.0-bin/bin
patching script interpreter paths in /nix/store/b8qfr2ndhh6vi1b309ac45q2g7j6jdyk-delve-1.0.0-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5ydhnnfxgvab365apr0mls5ppvcrx6r7-delve-1.0.0
/nix/store/5ydhnnfxgvab365apr0mls5ppvcrx6r7-delve-1.0.0/share/go/src/github.com/derekparker/delve/scripts/gencert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/5ydhnnfxgvab365apr0mls5ppvcrx6r7-delve-1.0.0/share/go/src/github.com/derekparker/delve/scripts/testsign: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/b8qfr2ndhh6vi1b309ac45q2g7j6jdyk-delve-1.0.0-bin
```
