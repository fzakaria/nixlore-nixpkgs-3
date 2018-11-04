From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix crash on startup with nvidia drivers
Date: Sun, 04 Nov 2018 12:46:55 +0000
Message-ID: <48047.c435666729@nixpkgs.nixlore.dev>
In-Reply-To: <48047@nixpkgs.nixlore.dev>
References: <48047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48047#issuecomment-435666729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48047&attempt_id=992ccf81-fbf9-43b6-9655-e9d3a669ec86)

Attempted: gnome3.mutter

Partial log (click to expand)
```
shrinking /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/lib/mutter/libmutter-clutter-2.so
shrinking /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/lib/mutter/libmutter-cogl-pango-2.so
shrinking /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/lib/mutter/libmutter-cogl-path-2.so
shrinking /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/lib/mutter/libmutter-cogl-2.so
gzipping man pages under /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/lib  /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/libexec  /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3/bin
patching script interpreter paths in /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3
checking for references to /build in /nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3...
/nix/store/nv4lyg85if91j68hdmsdjzglawybbpd2-mutter-3.28.3
```
