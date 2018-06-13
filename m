From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: 2.5.0 -> 2.6.0
Date: Wed, 13 Jun 2018 15:22:37 +0000
Message-ID: <41926.c396977689@nixpkgs.nixlore.dev>
In-Reply-To: <41926@nixpkgs.nixlore.dev>
References: <41926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41926#issuecomment-396977689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41926&attempt_id=91d70eea-a229-414a-8fb2-20307f8a5c1f)

Attempted: yq

Partial log (click to expand)
```
/build/yq-2.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0/lib  /nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0/bin
patching script interpreter paths in /nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0
checking for references to /build in /nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0...
wrapping `/nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0/bin/yq'...
wrapping `/nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0/bin/xq'...
/nix/store/cr89mks34vlsgkcpssyapzzj4vzypnwi-yq-2.6.0
```
