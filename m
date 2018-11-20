From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:54:11 +0000
Message-ID: <50835.c440300851@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440300851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=ec5a0806-8384-4981-8519-799146ef361b)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.306s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.403s
ok      cmd/vendor/golang.org/x/sys/unix        0.518s
ok      cmd/vet 4.799s
ok      cmd/vet/internal/cfg    0.134s
2018/11/20 14:54:11 Failed: exit status 1
builder for '/nix/store/9kc78jl7pzgm8bi4l0a840lsbmz4d9lp-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/mab1qzq0ij5c1s2q0py389pdwaqfg1h3-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v8ksgnv3v3mhdhg31y3hp5y6nh84fc1g-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/9kc78jl7pzgm8bi4l0a840lsbmz4d9lp-go-1.11.drv', '/nix/store/v8ksgnv3v3mhdhg31y3hp5y6nh84fc1g-blsd-2017-07-27.drv' failed
```
