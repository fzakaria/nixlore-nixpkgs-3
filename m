From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: 3.7.3 -> 3.7.4
Date: Wed, 04 Jul 2018 21:54:15 +0000
Message-ID: <43037.c402564162@nixpkgs.nixlore.dev>
In-Reply-To: <43037@nixpkgs.nixlore.dev>
References: <43037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43037#issuecomment-402564162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43037&attempt_id=087946dc-c641-42c0-adb4-3d3ac3a6d746)

Attempted: edbrowse

Partial log (click to expand)
```
install -Dm755 edbrowse /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4/bin/edbrowse
make: Leaving directory '/build/source/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4
shrinking /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4/bin/edbrowse
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4/bin
patching script interpreter paths in /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4
checking for references to /build in /nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4...
/nix/store/qai8p6qg05lzxr0afs7nhyavm9fgwj11-edbrowse-3.7.4
```
