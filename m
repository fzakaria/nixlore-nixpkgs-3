From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 08:30:50 +0000
Message-ID: <41192.c392696145@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392696145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=f9facd23-089b-411b-8952-5ea63769f632)

Attempted: a52dec, haskell.compiler.ghc802, haskell.compiler.ghc842, linuxPackages.perf, tinyxml

Partial log (click to expand)
```
/nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s2fmlbgfydj5pf2pgb75l91d80cmk9f9-ghc-8.4.2-doc
/nix/store/s2fmlbgfydj5pf2pgb75l91d80cmk9f9-ghc-8.4.2-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/s2fmlbgfydj5pf2pgb75l91d80cmk9f9-ghc-8.4.2-doc...
/nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4
/nix/store/f7jhkc1frnqb37l7h3gi51y4vc8qnwry-ghc-8.0.2
/nix/store/qqpj7di0zjbfwpziz5bn8w2kf9cyn42c-ghc-8.4.2
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44
/nix/store/ps9drs0ya9l81nk3kida9hkd5qcfamli-tinyxml-2.6.2
```
