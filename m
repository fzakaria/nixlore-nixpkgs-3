From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cil: fix build on Darwin
Date: Wed, 21 Feb 2018 19:07:52 +0000
Message-ID: <35282.c367435687@nixpkgs.nixlore.dev>
In-Reply-To: <35282@nixpkgs.nixlore.dev>
References: <35282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35282#issuecomment-367435687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35282&attempt_id=14a20278-6433-482a-b5ee-85e0a11e0809)

Partial log (click to expand)
```
Installing /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3/bin/cilly
make[1]: Leaving directory '/build/cil-1.7.3/lib'
/nix/store/iifwskzsm4jdapja57w9zasmvz830wg7-coreutils-8.29/bin/install -c -m 0755 bin/cilly.* /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3
shrinking /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3/bin/cilly.native
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3/lib  /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3/bin
patching script interpreter paths in /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3
checking for references to /build in /nix/store/f7ikbh6yhyi6ayz8m711g3y4zr47ms8b-ocaml-cil-1.7.3...
```
