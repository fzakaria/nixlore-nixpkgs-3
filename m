From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cil: fix build on Darwin
Date: Wed, 21 Feb 2018 19:13:25 +0000
Message-ID: <35282.c367437346@nixpkgs.nixlore.dev>
In-Reply-To: <35282@nixpkgs.nixlore.dev>
References: <35282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35282#issuecomment-367437346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35282&attempt_id=fadce278-67a0-4b73-aad2-27b5f4e88ba3)

Partial log (click to expand)
```
Installing /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/lib/perl5/App/Cilly/KeptFile.pm
Installing /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/lib/perl5/App/Cilly/OutputFile.pm
Installing /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/lib/perl5/App/Cilly/TempFile.pm
Installing /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/bin/cilly
make[1]: Leaving directory '/private/tmp/nix-build-ocaml-cil-1.7.3.drv-0/cil-1.7.3/lib'
/nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 0755 bin/cilly.* /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/bin
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/lib  /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3/bin
patching script interpreter paths in /nix/store/c0w3wb27hl01k3l94zydwl3xga7pj9c3-ocaml-cil-1.7.3
```
