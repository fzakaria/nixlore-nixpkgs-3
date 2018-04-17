From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agg: disable building of examples to fix build
Date: Tue, 17 Apr 2018 21:08:49 +0000
Message-ID: <39041.c382146965@nixpkgs.nixlore.dev>
In-Reply-To: <39041@nixpkgs.nixlore.dev>
References: <39041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39041#issuecomment-382146965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39041&attempt_id=e6fea65b-f033-4871-b67f-e57175fce28a)

Attempted: agg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5
shrinking /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5/lib/libaggplatformX11.so.2.0.4
shrinking /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5/lib/libaggfontfreetype.so.2.0.4
shrinking /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5/lib/libaggplatformsdl.so.2.0.4
shrinking /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5/lib/libagg.so.2.0.4
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5/lib
patching script interpreter paths in /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5
checking for references to /build in /nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5...
/nix/store/iciqiganyw47hgw1ba0jjl2y13xhi4yc-agg-2.5
```
