From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:54:49 +0000
Message-ID: <50835.c440301086@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440301086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=eebb0595-a78d-4f58-9cb0-b3360e1580ff)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.327s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.014s
ok      cmd/vendor/golang.org/x/sys/unix        0.451s
ok      cmd/vet 4.301s
ok      cmd/vet/internal/cfg    0.012s
2018/11/20 14:56:09 Failed: exit status 1
builder for '/nix/store/xqi9a9c930msg9d14fd11rpy4y3jxjjn-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/f9gx050lvykdnxxbza0v8x1ljk9bfvrl-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7566jd6m93g4b3lk9q3dw9bkrh7sr7hs-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7566jd6m93g4b3lk9q3dw9bkrh7sr7hs-blsd-2017-07-27.drv', '/nix/store/xqi9a9c930msg9d14fd11rpy4y3jxjjn-go-1.11.drv' failed
```
