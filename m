From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.6.0
Date: Sat, 06 Jan 2018 03:07:27 +0000
Message-ID: <32762.r87065581@nixpkgs.nixlore.dev>
In-Reply-To: <32762@nixpkgs.nixlore.dev>
References: <32762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32762#pullrequestreview-87065581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```

Total Test time (real) =  23.75 sec

The following tests FAILED:
	779 - lit-tests (Failed)
Errors while running CTest
builder for ‘/nix/store/zs1rwffpb41kvzsgnmm0b71snkif63ab-ldcBuild-1.6.0.drv’ failed with exit code 8
cannot build derivation ‘/nix/store/317xj3rgzzdywyf0mwbbp3djlprvsjmd-ldcUnittests-1.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h2sr39c919pimg05d1ly0z7j5i35222j-ldc-1.6.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/h2sr39c919pimg05d1ly0z7j5i35222j-ldc-1.6.0.drv’ failed
```
