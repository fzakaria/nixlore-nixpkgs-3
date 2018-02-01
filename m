From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Thu, 01 Feb 2018 06:18:54 +0000
Message-ID: <34457.c362169971@nixpkgs.nixlore.dev>
In-Reply-To: <34457@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#issuecomment-362169971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34457&attempt_id=none)

Partial log (click to expand)
```
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file lib/Support/Unix/Memory.inc.rej
builder for '/nix/store/i92fqldk238rl07g26bkjqxvkv94fra8-llvm-6.0.0rc1.drv' failed with exit code 1
cannot build derivation '/nix/store/b5jrr1h8b46ygimw9lp4drcnxn87hw8h-clang-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/irx1p6ad17rd4lnjzipyxk3m1d8209fm-clang-manpages-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y1a9xzcngy03br51sbprglql0i5nb8ly-lld-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6gz68lw4cxn3hdn07rx5k7darl2xw61p-clang-wrapper-6.0.0rc1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8r11d5hv3rqxv17038nj2fwkhw9n8wqx-lldb-6.0.0rc1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6gz68lw4cxn3hdn07rx5k7darl2xw61p-clang-wrapper-6.0.0rc1.drv', '/nix/store/8r11d5hv3rqxv17038nj2fwkhw9n8wqx-lldb-6.0.0rc1.drv', '/nix/store/y1a9xzcngy03br51sbprglql0i5nb8ly-lld-6.0.0rc1.drv' failed
```
