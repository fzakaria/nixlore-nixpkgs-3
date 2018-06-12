From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.8.8 -> 1.8.10
Date: Tue, 12 Jun 2018 06:35:14 +0000
Message-ID: <41868.c396481094@nixpkgs.nixlore.dev>
In-Reply-To: <41868@nixpkgs.nixlore.dev>
References: <41868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41868#issuecomment-396481094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41868&attempt_id=4eef5e69-e2e5-458b-8b67-a13ede9d9c1e)

Attempted: go-ethereum

Partial log (click to expand)
```
shrinking /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10/bin/p2psim
shrinking /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10/bin/puppeth
shrinking /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10/bin/bootnode
shrinking /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10/bin/faucet
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10/bin
patching script interpreter paths in /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10
checking for references to /build in /nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10...
cannot find section .dynamic
/nix/store/dfk6cj3839hikzqgs8a4wv1f59s9cbra-go-ethereum-1.8.10
```
