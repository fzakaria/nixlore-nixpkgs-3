From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.1 -> 0.9.2
Date: Wed, 08 Aug 2018 09:18:19 +0000
Message-ID: <44692.c411342436@nixpkgs.nixlore.dev>
In-Reply-To: <44692@nixpkgs.nixlore.dev>
References: <44692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44692#issuecomment-411342436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44692&attempt_id=1ca00cf7-1fea-4b0f-9d06-1a335d67f2d2)

Attempted: restic

Partial log (click to expand)
```
shrinking /nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin/bin
patching script interpreter paths in /nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin
checking for references to /build in /nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin...
cannot find section .dynamic
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/gykjf7981l53580fj0rd9qd3d59p4s34-restic-0.9.2-bin
```
