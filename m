From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:41:51 +0000
Message-ID: <50835.c440296503@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440296503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=a6a5407c-0807-4d08-bde1-aaf28b543016)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.328s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.007s
ok      cmd/vendor/golang.org/x/sys/unix        0.401s
ok      cmd/vet 6.432s
ok      cmd/vet/internal/cfg    0.005s
2018/11/20 14:41:50 Failed: exit status 1
builder for '/nix/store/mbll1pxhqrwxfz7v9v2lrnjy1v403rf3-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/yrk8a96q62m6j32bha500ws71cdj8pp3-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/70yyx0qzgqps3w7g8kaiq1hvi5x14c2p-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/70yyx0qzgqps3w7g8kaiq1hvi5x14c2p-blsd-2017-07-27.drv', '/nix/store/mbll1pxhqrwxfz7v9v2lrnjy1v403rf3-go-1.11.drv' failed
```
