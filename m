From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 28 May 2018 07:23:29 +0000
Message-ID: <41165.c392442449@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392442449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=e568a832-fc70-40c9-a0d7-4dd55e65f5e0)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/g5cz1s2rwc74ws3x29x1zhvbl629h22q-qemu-for-nixos-tests-2.12.0
checking for references to /build in /nix/store/g5cz1s2rwc74ws3x29x1zhvbl629h22q-qemu-for-nixos-tests-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
/nix/store/g5cz1s2rwc74ws3x29x1zhvbl629h22q-qemu-for-nixos-tests-2.12.0
```
