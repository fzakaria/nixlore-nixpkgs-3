From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Wed, 10 Oct 2018 18:14:20 +0000
Message-ID: <48168.c428675864@nixpkgs.nixlore.dev>
In-Reply-To: <48168@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#issuecomment-428675864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48168&attempt_id=a6c84098-210b-4185-bf74-e14ae812992f)

Attempted: prooftree

Partial log (click to expand)
```
cp prooftree.1 /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13
shrinking /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13/bin/prooftree
gzipping man pages under /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13/bin
patching script interpreter paths in /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13
checking for references to /build in /nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13...
/nix/store/xd6ww87h1d8rxj2alg3xyczn7g2166n7-prooftree-0.13
```
