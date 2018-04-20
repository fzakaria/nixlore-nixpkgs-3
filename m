From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.42 -> 2.44
Date: Fri, 20 Apr 2018 21:14:35 +0000
Message-ID: <39280.c383224398@nixpkgs.nixlore.dev>
In-Reply-To: <39280@nixpkgs.nixlore.dev>
References: <39280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39280#issuecomment-383224398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39280&attempt_id=1ba38310-c186-447a-81ce-4ba2a75dd35c)

Attempted: asymptote

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/7kmc5wcdigbym2h6drf795m5q6pjnn4x-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/xzbdzw5l5pan1cqsz4q4x1fykqq41zlf-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/09913jf2y9dqinj1wqd9g5i2lqddyq88-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/74j06si2f7069r8bzv39p3cp9ya872gb-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v3sv69mmi6qkx609aybjzkm6v24vcwnq-asymptote-2.44.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/v3sv69mmi6qkx609aybjzkm6v24vcwnq-asymptote-2.44.drv' failed
```
