From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.4 -> 1.7.5
Date: Mon, 13 Aug 2018 22:54:43 +0000
Message-ID: <44736.c412692675@nixpkgs.nixlore.dev>
In-Reply-To: <44736@nixpkgs.nixlore.dev>
References: <44736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44736#issuecomment-412692675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44736&attempt_id=dcba2f42-dbdd-415f-8d08-f6081d105be2)

Attempted: ocamlPackages.ocaml_extlib, virt-top, beluga

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable
shrinking /nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable/bin/virt-top
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable/bin
patching script interpreter paths in /nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable
checking for references to /build in /nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable...
/nix/store/gc303xdg63ilr9wq792m50wia9b8ccq8-ocaml4.05.0-extlib-1.7.5
/nix/store/cfxr3lyca7v2w4mj8grrdq8l77qj4br4-virt-top-2017-11-18-unstable
/nix/store/dmdm0h1rgzlfjcn6x2097apxlbygjrqy-beluga-20180403
```
