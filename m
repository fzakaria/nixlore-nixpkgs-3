From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:43:27 +0000
Message-ID: <50835.c440297050@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440297050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=d2c98314-2ce9-4214-afab-db3da294fdcc)

Attempted: direnv

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.420s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.017s
ok      cmd/vendor/golang.org/x/sys/unix        0.398s
ok      cmd/vet 4.459s
ok      cmd/vet/internal/cfg    0.008s
2018/11/20 14:44:48 Failed: exit status 1
builder for '/nix/store/xqi9a9c930msg9d14fd11rpy4y3jxjjn-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/f9gx050lvykdnxxbza0v8x1ljk9bfvrl-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xn57055nksnh9008n2mag0ggiibs8mhx-direnv-2.17.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/xn57055nksnh9008n2mag0ggiibs8mhx-direnv-2.17.0.drv' failed
```
