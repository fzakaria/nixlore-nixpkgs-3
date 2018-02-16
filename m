From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: 2.6.6 -> 2.6.9
Date: Fri, 16 Feb 2018 17:37:48 +0000
Message-ID: <35033.c366305209@nixpkgs.nixlore.dev>
In-Reply-To: <35033@nixpkgs.nixlore.dev>
References: <35033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35033#issuecomment-366305209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35033&attempt_id=5c69bd4b-9f6d-447f-96ca-66c9fcb8a074)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin
shrinking /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin/bin/.buildkite-agent-wrapped
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin/libexec  /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin/bin
patching script interpreter paths in /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin
checking for references to /build in /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin...
wrapper script /nix/store/k72r4m0waz14jk00gbxblkbqzi8fhzyx-buildkite-agent-2.6.9-bin/bin/buildkite-agent contains a forbidden reference to /build
builder for '/nix/store/45yf2sj3vzzd323brq14hqcfrnv69b4g-buildkite-agent-2.6.9.drv' failed with exit code 1
error: build of '/nix/store/45yf2sj3vzzd323brq14hqcfrnv69b4g-buildkite-agent-2.6.9.drv' failed
```
