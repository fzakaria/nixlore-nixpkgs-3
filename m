From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.14 -> 0.9.15
Date: Thu, 09 Aug 2018 02:49:35 +0000
Message-ID: <44787.c411619528@nixpkgs.nixlore.dev>
In-Reply-To: <44787@nixpkgs.nixlore.dev>
References: <44787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44787#issuecomment-411619528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44787&attempt_id=ea07504b-fb60-4486-88a1-2a0f5e2a45c2)

Attempted: drumgizmo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15
shrinking /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/bin/dgreftest
shrinking /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/bin/drumgizmo
shrinking /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/lib/lv2/drumgizmo.lv2/drumgizmo.so
gzipping man pages under /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/lib  /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15/bin
patching script interpreter paths in /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15
checking for references to /build in /nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15...
/nix/store/vs1hhd0awj270cq7dz21kk6gafpiv43r-drumgizmo-0.9.15
```
