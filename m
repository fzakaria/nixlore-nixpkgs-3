From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 03:11:31 +0000
Message-ID: <41165.c392640953@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392640953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=debb1566-55c0-4cba-bdc5-0259d6445799)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/wbfdcr44a92wzb0nd0q94nnr7mxim79p-qemu-for-nixos-tests-2.12.0
checking for references to /build in /nix/store/wbfdcr44a92wzb0nd0q94nnr7mxim79p-qemu-for-nixos-tests-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
/nix/store/wbfdcr44a92wzb0nd0q94nnr7mxim79p-qemu-for-nixos-tests-2.12.0
```
