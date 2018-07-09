From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Mon, 09 Jul 2018 21:13:09 +0000
Message-ID: <42885.c403622318@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403622318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=3b230925-4e59-42b1-9a0f-d139fd5c7354)

Attempted: gildas

Partial log (click to expand)
```

Warning: 'tweight' may be used uninitialized in this function [-Wmaybe-uninitialized]
make[3]: Leaving directory '/build/gildas-src-jul18a/contrib/imager/lib'
make[2]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[2]: Leaving directory '/build/gildas-src-jul18a/contrib/imager'
make[1]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-jul18a/contrib'
make: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/avrziafyvg336g2acisvdl9nbay20pb4-gildas-20180701_a.drv' failed with exit code 2
error: build of '/nix/store/avrziafyvg336g2acisvdl9nbay20pb4-gildas-20180701_a.drv' failed
```
