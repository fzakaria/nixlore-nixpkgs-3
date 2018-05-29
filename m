From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 03:50:41 +0000
Message-ID: <41165.c392645253@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392645253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=b9ea05c8-ee70-4595-8305-725b92916028)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2rkz845i1j1a8p9wzc5ydyvw56c4sl00-qemu-for-nixos-tests-2.12.0
checking for references to /build in /nix/store/2rkz845i1j1a8p9wzc5ydyvw56c4sl00-qemu-for-nixos-tests-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
/nix/store/2rkz845i1j1a8p9wzc5ydyvw56c4sl00-qemu-for-nixos-tests-2.12.0
```
