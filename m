From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_2: 2.3.2 -> 2.4.3
Date: Tue, 09 Oct 2018 23:04:33 +0000
Message-ID: <48118.c428382658@nixpkgs.nixlore.dev>
In-Reply-To: <48118@nixpkgs.nixlore.dev>
References: <48118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48118#issuecomment-428382658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48118&attempt_id=42b2aed9-a105-42b9-9b78-8c099a340afb)

Attempted: prometheus_2

Partial log (click to expand)
```
shrinking /nix/store/0gmhzriyzcxxhzzl7r2ipr2a8brylfri-prometheus-2.4.3-bin/bin/promtool
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gmhzriyzcxxhzzl7r2ipr2a8brylfri-prometheus-2.4.3-bin/bin
patching script interpreter paths in /nix/store/0gmhzriyzcxxhzzl7r2ipr2a8brylfri-prometheus-2.4.3-bin
checking for references to /build in /nix/store/0gmhzriyzcxxhzzl7r2ipr2a8brylfri-prometheus-2.4.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/d3ij8g0ify3c6yb59r7lb7n3ibdjbfqp-prometheus-2.4.3
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d3ij8g0ify3c6yb59r7lb7n3ibdjbfqp-prometheus-2.4.3
checking for references to /build in /nix/store/d3ij8g0ify3c6yb59r7lb7n3ibdjbfqp-prometheus-2.4.3...
/nix/store/0gmhzriyzcxxhzzl7r2ipr2a8brylfri-prometheus-2.4.3-bin
```
