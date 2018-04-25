From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.358 -> 1.9.0.375
Date: Wed, 25 Apr 2018 21:32:28 +0000
Message-ID: <39490.c384441169@nixpkgs.nixlore.dev>
In-Reply-To: <39490@nixpkgs.nixlore.dev>
References: <39490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39490#issuecomment-384441169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39490&attempt_id=2ec773d0-674d-46ac-9d6e-03de3d118274)

Attempted: clojure

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c1fx8x85qj567iiabny7imgs69f86z9-clojure-1.9.0.375/bin
patching script interpreter paths in /nix/store/4c1fx8x85qj567iiabny7imgs69f86z9-clojure-1.9.0.375
/nix/store/4c1fx8x85qj567iiabny7imgs69f86z9-clojure-1.9.0.375/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4c1fx8x85qj567iiabny7imgs69f86z9-clojure-1.9.0.375/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s61ng2alb5zsyrsw8v6w9pdh2xh2zikp-clojure-1.9.0.375-prefix/libexec
patching script interpreter paths in /nix/store/s61ng2alb5zsyrsw8v6w9pdh2xh2zikp-clojure-1.9.0.375-prefix
/nix/store/4c1fx8x85qj567iiabny7imgs69f86z9-clojure-1.9.0.375
```
