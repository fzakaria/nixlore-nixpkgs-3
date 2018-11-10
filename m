From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caf: 0.16.0 -> 0.16.2
Date: Sat, 10 Nov 2018 16:16:00 +0000
Message-ID: <50185.c437595091@nixpkgs.nixlore.dev>
In-Reply-To: <50185@nixpkgs.nixlore.dev>
References: <50185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50185#issuecomment-437595091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50185&attempt_id=5c8d4ffb-434f-4a14-8e0a-af24c8b59dac)

Attempted: caf

Partial log (click to expand)
```
-- Installing: /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2/share/caf/tools/caf-vec.cpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2
shrinking /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2/lib/libcaf_io.so.0.16.2
shrinking /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2/lib/libcaf_core.so.0.16.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2/lib
patching script interpreter paths in /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2
checking for references to /build in /nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2...
cannot link '/nix/store/.links/0bjy7zv2gqs4vsjnzksjv0yrlgiskfyfn7a4j702f0ckf4wh8vhn' to '/nix/store/lh3x34cjf2np72z20b2kj7wyz4hhb1v0-actor-framework-0.16.2/include/caf/stream.hpp': No space left on device
```
