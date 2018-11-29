From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libngspice: 28 -> 29
Date: Thu, 29 Nov 2018 10:40:09 +0000
Message-ID: <50685.c442787278@nixpkgs.nixlore.dev>
In-Reply-To: <50685@nixpkgs.nixlore.dev>
References: <50685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50685#issuecomment-442787278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50685&attempt_id=0dd78612-6923-4a23-ad6a-96b02f40e830)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/lib/ngspice/xtradev.cm
shrinking /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/lib/ngspice/analog.cm
shrinking /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/lib/ngspice/digital.cm
shrinking /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/lib/ngspice/spice2poly.cm
shrinking /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/bin/cmpp
gzipping man pages under /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/lib  /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29/bin
patching script interpreter paths in /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29
checking for references to /build in /nix/store/00yvkby3sfy31c3aly5p5xflflwp48cz-libngspice-29...
```
