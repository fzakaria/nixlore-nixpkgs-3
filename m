From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 06:07:52 +0000
Message-ID: <41165.c392662635@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392662635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=95b7927f-8144-4863-929a-1c774fb164f0)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lmr1pg50ls8h80xfqvlnngpj4jir9b1n-qemu-for-nixos-tests-2.12.0
checking for references to /build in /nix/store/lmr1pg50ls8h80xfqvlnngpj4jir9b1n-qemu-for-nixos-tests-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
/nix/store/lmr1pg50ls8h80xfqvlnngpj4jir9b1n-qemu-for-nixos-tests-2.12.0
```
