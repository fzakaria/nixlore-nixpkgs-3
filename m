From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3 -> 2.2.3a
Date: Sat, 31 Mar 2018 19:57:38 +0000
Message-ID: <38249.c377719109@nixpkgs.nixlore.dev>
In-Reply-To: <38249@nixpkgs.nixlore.dev>
References: <38249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38249#issuecomment-377719109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38249&attempt_id=cf2324a9-b3bf-41ce-bc41-eea2a4123891)

Attempted: discount

Partial log (click to expand)
```
/nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a/include
#/nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a
shrinking /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a/bin/markdown
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a/lib  /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a/bin
patching script interpreter paths in /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a
checking for references to /build in /nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a...
/nix/store/934124pgd9a811fpa6hwrff1l4iv2g4f-discount-2.2.3a
```
