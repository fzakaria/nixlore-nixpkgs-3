From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpid: 2.0.30 -> 2.0.31
Date: Tue, 20 Nov 2018 02:18:42 +0000
Message-ID: <50815.c440112592@nixpkgs.nixlore.dev>
In-Reply-To: <50815@nixpkgs.nixlore.dev>
References: <50815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50815#issuecomment-440112592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50815&attempt_id=0662ee94-e260-4d1c-8894-bffaefca664d)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/bin/acpi_listen
shrinking /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/sbin/acpid
shrinking /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/sbin/kacpimon
gzipping man pages under /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/bin  /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/sbin
patching script interpreter paths in /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31
checking for references to /build in /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31...
moving /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/sbin/* to /nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31/bin
/nix/store/4gp94famymlr07c5zz19203wr4dlb885-acpid-2.0.31
```
