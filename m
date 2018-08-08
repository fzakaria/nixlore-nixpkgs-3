From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csv: 2.0 -> 2.1
Date: Wed, 08 Aug 2018 21:42:50 +0000
Message-ID: <44735.c411562027@nixpkgs.nixlore.dev>
In-Reply-To: <44735@nixpkgs.nixlore.dev>
References: <44735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44735#issuecomment-411562027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44735&attempt_id=6194176f-0ef4-478a-83f1-afff55ff9420)

Attempted: ocamlPackages.csv, virt-top

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virt-top-18a751d/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable
shrinking /nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable/bin/virt-top
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable/bin
patching script interpreter paths in /nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable
checking for references to /build in /nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable...
/nix/store/qsgm56bg4rjp2ym4px9xbi8m2pwzkwgv-ocaml4.05.0-csv-2.1
/nix/store/1dsmrpd9nb6qwpfp7har765gay9iipd4-virt-top-2017-11-18-unstable
```
