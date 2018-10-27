From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.1.3 -> 2.1.6
Date: Sat, 27 Oct 2018 03:17:32 +0000
Message-ID: <49205.c433586410@nixpkgs.nixlore.dev>
In-Reply-To: <49205@nixpkgs.nixlore.dev>
References: <49205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49205#issuecomment-433586410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49205&attempt_id=b4364d27-8f9e-47e0-bf3d-2e575ece21b2)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.1.6'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6
shrinking /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6/lib/pgroonga.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6/lib  /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6/bin
patching script interpreter paths in /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6
checking for references to /build in /nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6...
/nix/store/h8s8pwyh7fa9lisj0l73njr0pzhi6q25-pgroonga-2.1.6
```
