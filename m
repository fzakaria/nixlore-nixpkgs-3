From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.1 -> 1.20.2
Date: Tue, 19 Jun 2018 16:14:01 +0000
Message-ID: <42249.c398457282@nixpkgs.nixlore.dev>
In-Reply-To: <42249@nixpkgs.nixlore.dev>
References: <42249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42249#issuecomment-398457282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42249&attempt_id=262a6c96-5e37-4eb9-8fed-e7307d80e73f)

Attempted: mate.libmatekbd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2
shrinking /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2/lib/libmatekbdui.so.4.2.0
shrinking /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2/lib/libmatekbd.so.4.2.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2/lib
patching script interpreter paths in /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2
checking for references to /build in /nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2...
/nix/store/yfvwmb03y7y9r2y9c7an9bz4vg4nsxm3-libmatekbd-1.20.2
```
