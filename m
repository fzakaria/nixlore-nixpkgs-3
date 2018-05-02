From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix broken symlink in output
Date: Wed, 02 May 2018 03:43:58 +0000
Message-ID: <39094.c385856506@nixpkgs.nixlore.dev>
In-Reply-To: <39094@nixpkgs.nixlore.dev>
References: <39094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39094#issuecomment-385856506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39094&attempt_id=49fc4a46-10dd-4444-a579-e29cead45780)

Attempted: vulkan-loader

Partial log (click to expand)
```
checking for references to /build in /nix/store/lkqvizvbp6ahxvd0mx9pcipz9lggxgfx-vulkan-loader-1.1.70.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos
shrinking /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos/bin/.cubepp-wrapped
shrinking /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos/bin/.cube-wrapped
shrinking /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos/bin/smoketest
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos/bin
patching script interpreter paths in /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos
checking for references to /build in /nix/store/mfmr4a9pjkyn20jzsrmhvs5wi9m7w5fp-vulkan-loader-1.1.70.0-demos...
/nix/store/4kc93445zvmjnl70f66gph9xp12mzp5q-vulkan-loader-1.1.70.0
```
