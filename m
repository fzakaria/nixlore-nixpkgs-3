From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:11:05 +0000
Message-ID: <50835.c440286260@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440286260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=4d4a24ea-8aa5-4a99-a32e-7a4477fbb6c1)

Attempted: pkgsCross.aarch64-multiplatform.blsd

Partial log (click to expand)
```
ok      cmd/vet 5.213s
ok      cmd/vet/internal/cfg    0.062s
2018/11/20 14:11:04 Failed: exit status 1
builder for '/nix/store/9qmirlvlj74q3qds8wk6banfm1p8baag-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/fvprgzdra5knwnqndqp17m6i0nqd1pdy-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
2018/11/20 14:11:04 Failed: exit status 1
builder for '/nix/store/paznsz2i48klxi4khsa0lypk3mn3in00-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/ij99ffphkygw7c8sq444nslm7lca94zn-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3x615ivadfzsr52inl4qm6vnimbz7ldr-blsd-2017-07-27.drv': 3 dependencies couldn't be built
error: build of '/nix/store/3x615ivadfzsr52inl4qm6vnimbz7ldr-blsd-2017-07-27.drv' failed
```
