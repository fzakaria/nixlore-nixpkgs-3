From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: Add darwin support
Date: Tue, 14 Aug 2018 08:15:38 +0000
Message-ID: <45010.c412791891@nixpkgs.nixlore.dev>
In-Reply-To: <45010@nixpkgs.nixlore.dev>
References: <45010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45010#issuecomment-412791891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45010&attempt_id=b59b11fb-e3e2-4f28-8c53-04b401d7f1e2)

Attempted: zn_poly

Partial log (click to expand)
```
All tests passed.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9
shrinking /nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9/lib/libzn_poly.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9/lib
patching script interpreter paths in /nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9
checking for references to /build in /nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9...
/nix/store/lr71y5api2aqbrx26snvllm0d410wqi7-zn_poly-0.9
```
