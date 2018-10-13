From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sat, 13 Oct 2018 14:23:18 +0000
Message-ID: <48319.c429546193@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-429546193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48319&attempt_id=5635558f-d71e-4a2a-b50a-89d2ad276fab)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wbmn0hhbjv4ywmhrzlahrd1niz4m6j2p-nextcloud-14.0.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbmn0hhbjv4ywmhrzlahrd1niz4m6j2p-nextcloud-14.0.3/lib
patching script interpreter paths in /nix/store/wbmn0hhbjv4ywmhrzlahrd1niz4m6j2p-nextcloud-14.0.3
checking for references to /build in /nix/store/wbmn0hhbjv4ywmhrzlahrd1niz4m6j2p-nextcloud-14.0.3...
/nix/store/wbmn0hhbjv4ywmhrzlahrd1niz4m6j2p-nextcloud-14.0.3
```
