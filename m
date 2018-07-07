From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add valaSupport
Date: Sat, 07 Jul 2018 10:55:39 +0000
Message-ID: <43129.c403207285@nixpkgs.nixlore.dev>
In-Reply-To: <43129@nixpkgs.nixlore.dev>
References: <43129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43129#issuecomment-403207285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43129&attempt_id=226c660a-633a-4cfa-9be9-d3a41b4bbbe5)

Attempted: gtkspell3

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fad7frkbjg2n5by7s3yz050il0nizakk-gtkspell-3.0.9/lib
patching script interpreter paths in /nix/store/fad7frkbjg2n5by7s3yz050il0nizakk-gtkspell-3.0.9
checking for references to /build in /nix/store/fad7frkbjg2n5by7s3yz050il0nizakk-gtkspell-3.0.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/vk0q0klc2yqsp6gq2314gdmd21rkrj65-gtkspell-3.0.9-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk0q0klc2yqsp6gq2314gdmd21rkrj65-gtkspell-3.0.9-dev/lib
patching script interpreter paths in /nix/store/vk0q0klc2yqsp6gq2314gdmd21rkrj65-gtkspell-3.0.9-dev
checking for references to /build in /nix/store/vk0q0klc2yqsp6gq2314gdmd21rkrj65-gtkspell-3.0.9-dev...
/nix/store/fad7frkbjg2n5by7s3yz050il0nizakk-gtkspell-3.0.9
```
