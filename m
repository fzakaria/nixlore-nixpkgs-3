From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.32.0 -> 1.34.0
Date: Thu, 18 Oct 2018 14:44:15 +0000
Message-ID: <48666.c431036730@nixpkgs.nixlore.dev>
In-Reply-To: <48666@nixpkgs.nixlore.dev>
References: <48666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48666#issuecomment-431036730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48666&attempt_id=36dea8dd-0301-4df2-aa03-93eaa356c71e)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1i71q1346w24h6n0mw1gda2l1wci2kcr-nghttp2-1.34.0-dev/lib
patching script interpreter paths in /nix/store/1i71q1346w24h6n0mw1gda2l1wci2kcr-nghttp2-1.34.0-dev
checking for references to /build in /nix/store/1i71q1346w24h6n0mw1gda2l1wci2kcr-nghttp2-1.34.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/viwkzq07936yi7yjqxywy907lfkii86h-nghttp2-1.34.0-lib
shrinking /nix/store/viwkzq07936yi7yjqxywy907lfkii86h-nghttp2-1.34.0-lib/lib/libnghttp2.so.14.17.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/viwkzq07936yi7yjqxywy907lfkii86h-nghttp2-1.34.0-lib/lib
patching script interpreter paths in /nix/store/viwkzq07936yi7yjqxywy907lfkii86h-nghttp2-1.34.0-lib
checking for references to /build in /nix/store/viwkzq07936yi7yjqxywy907lfkii86h-nghttp2-1.34.0-lib...
```
