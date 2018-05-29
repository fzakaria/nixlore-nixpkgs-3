From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 02:20:09 +0000
Message-ID: <41165.c392634482@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392634482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=33ca88f4-8b5e-483d-a45a-aa8a32e9e910)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xcv4a8d27msnn2wialrp26wf8rcr2dnk-qemu-for-nixos-tests-2.12.0
checking for references to /build in /nix/store/xcv4a8d27msnn2wialrp26wf8rcr2dnk-qemu-for-nixos-tests-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
/nix/store/xcv4a8d27msnn2wialrp26wf8rcr2dnk-qemu-for-nixos-tests-2.12.0
```
