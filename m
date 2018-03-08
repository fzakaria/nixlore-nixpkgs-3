From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sawja: 1.5.2 -> 1.5.3
Date: Thu, 08 Mar 2018 21:02:01 +0000
Message-ID: <36562.c371623168@nixpkgs.nixlore.dev>
In-Reply-To: <36562@nixpkgs.nixlore.dev>
References: <36562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36562#issuecomment-371623168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36562&attempt_id=38d5a97f-9c74-4a6d-927b-91c26e76eb1a)

Partial log (click to expand)
```
shrinking /nix/store/dfrzd3scs3gllgvjwzihayk2k3qyikvn-ocaml4.06.1-sawja-1.5.3/lib/ocaml/4.06.1/site-lib/sawja/sawja_pack.o
wrong ELF type
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfrzd3scs3gllgvjwzihayk2k3qyikvn-ocaml4.06.1-sawja-1.5.3/lib
patching script interpreter paths in /nix/store/dfrzd3scs3gllgvjwzihayk2k3qyikvn-ocaml4.06.1-sawja-1.5.3
checking for references to /build in /nix/store/dfrzd3scs3gllgvjwzihayk2k3qyikvn-ocaml4.06.1-sawja-1.5.3...
wrong ELF type
/nix/store/p9izrcww36jdjbb6v8x5r27v975w3vfk-ocaml4.04.2-sawja-1.5.3
/nix/store/50mp7qcfhwkdx30bzc4k17s7nhrzafp2-ocaml4.05.0-sawja-1.5.3
/nix/store/dfrzd3scs3gllgvjwzihayk2k3qyikvn-ocaml4.06.1-sawja-1.5.3
```
