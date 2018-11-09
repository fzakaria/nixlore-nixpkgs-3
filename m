From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018.09.04 -> 2018.10.27
Date: Fri, 09 Nov 2018 23:46:42 +0000
Message-ID: <50086.c437530548@nixpkgs.nixlore.dev>
In-Reply-To: <50086@nixpkgs.nixlore.dev>
References: <50086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50086#issuecomment-437530548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50086&attempt_id=3d2431ed-ffed-4085-98b0-aae9ed139c91)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27
shrinking /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27/bin/kak
gzipping man pages under /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27/bin
patching script interpreter paths in /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27
checking for references to /build in /nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27...
/nix/store/rgfdqkwfv6bi32bkcmn76mz3janz6bll-kakoune-unstable-2018.10.27
```
