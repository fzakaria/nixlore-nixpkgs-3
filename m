From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.0 -> 1.11.1
Date: Sun, 23 Sep 2018 12:00:59 +0000
Message-ID: <47211.c423811417@nixpkgs.nixlore.dev>
In-Reply-To: <47211@nixpkgs.nixlore.dev>
References: <47211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47211#issuecomment-423811417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47211&attempt_id=a5392a82-0e14-4b52-859b-ac902c1d7c67)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
/private/tmp/nix-build-pre_commit-1.11.1.drv-0/pre_commit-1.11.1
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/lib  /nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/bin
patching script interpreter paths in /nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1
/nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/zikcgg9visw3cwnyzbpkp1p2rj6zm5xr-python3-3.6.6/bin/python"
wrapping `/nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/bin/pre-commit-validate-manifest'...
wrapping `/nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/bin/pre-commit-validate-config'...
wrapping `/nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1/bin/pre-commit'...
/nix/store/6cw78gphsikff3g9zy520d1zarkp1wyc-pre_commit-1.11.1
```
