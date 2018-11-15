From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freesweep: use fetchFromGitHub instead of fetchurl as per #32997
Date: Thu, 15 Nov 2018 07:32:30 +0000
Message-ID: <50388.c438944820@nixpkgs.nixlore.dev>
In-Reply-To: <50388@nixpkgs.nixlore.dev>
References: <50388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50388#issuecomment-438944820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50388&attempt_id=b9630e5c-7871-4500-be5c-1bbec1e88a42)

Attempted: freesweep

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1
shrinking /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1/bin/freesweep
gzipping man pages under /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1/bin
patching script interpreter paths in /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1
checking for references to /build in /nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1...
/nix/store/dd2albgk0glfj5cr9023x1zgmr29nk2d-freesweep-1.0.1
```
