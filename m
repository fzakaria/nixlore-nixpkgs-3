From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.jingoo: 1.2.7 -> 1.2.18
Date: Sun, 29 Jul 2018 19:17:33 +0000
Message-ID: <44106.c408699259@nixpkgs.nixlore.dev>
In-Reply-To: <44106@nixpkgs.nixlore.dev>
References: <44106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44106#issuecomment-408699259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44106&attempt_id=ad636307-e405-4936-bcc2-54d3b9f4e201)

Attempted: ocamlPackages.jingoo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18
shrinking /nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18/lib/ocaml/4.05.0/site-lib/jingoo/jingoo_mt.o
wrong ELF type
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18/lib
patching script interpreter paths in /nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18
checking for references to /build in /nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18...
wrong ELF type
/nix/store/7rrlc44m07khqkp7baxp96xs1kb2w4mw-ocaml4.05.0-jingoo-1.2.18
```
