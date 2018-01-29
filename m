From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs `site-lisp` subdirectory support
Date: Mon, 29 Jan 2018 09:43:21 +0000
Message-ID: <33416.r92138018@nixpkgs.nixlore.dev>
In-Reply-To: <33416@nixpkgs.nixlore.dev>
References: <33416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33416#pullrequestreview-92138018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33416)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18
shrinking /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18/bin/mu
gzipping man pages under /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18/bin
patching script interpreter paths in /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18
checking for references to /build in /nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18...
/nix/store/xajgzwva2lrjxgp7kvp582r59gw9087q-emacs-25.3
/nix/store/p5pkkr11ihmvmc1g4ffd2d4zy87qlbzj-mu-0.9.18
```
