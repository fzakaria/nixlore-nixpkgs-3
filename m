From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 14 Oct 2018 10:32:50 +0000
Message-ID: <48383.c429614102@nixpkgs.nixlore.dev>
In-Reply-To: <48383@nixpkgs.nixlore.dev>
References: <48383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48383#issuecomment-429614102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48383&attempt_id=e017cc3b-1ed5-49db-a406-52405ec4ee78)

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
