From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_3: 0.3.30 -> 0.3.34
Date: Fri, 20 Apr 2018 13:05:51 +0000
Message-ID: <39241.c383089568@nixpkgs.nixlore.dev>
In-Reply-To: <39241@nixpkgs.nixlore.dev>
References: <39241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39241#issuecomment-383089568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39241&attempt_id=16eaef79-011d-4b69-a74d-98bb00129d4b)

Attempted: gegl_0_3

Partial log (click to expand)
```
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/lib/gegl-0.3/rgbe-load.so
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/lib/gegl-0.3/rgbe-save.so
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/lib/gegl-0.3/npd.so
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/bin/gegl
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/bin/gcut
shrinking /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/bin/gegl-imgcmp
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/lib  /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34/bin
patching script interpreter paths in /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34
checking for references to /build in /nix/store/54ngxinz13s4w7m95gsj9xzpmkby7whh-gegl-0.3.34...
```
