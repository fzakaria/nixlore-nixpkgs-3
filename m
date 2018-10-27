From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Sat, 27 Oct 2018 21:56:21 +0000
Message-ID: <49249.c433658180@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433658180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=fbece398-f602-4e55-957f-3d4a6a723d98)

Attempted: sage

Partial log (click to expand)
```
> stopifnot(abs(mean(r) - 1) < 0.003)
Error: abs(mean(r) - 1) < 0.003 is not TRUE
Execution halted
builder for '/nix/store/inzccvmaqsa0iznzjhk4nddpqmndiv1d-R-3.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/0p0nf43kmnrvgrx10pdizfxhhinb72im-R-3.4.4-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lwmsa8fc04m4by2598fvy5w97ardy0a0-sage-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zy5485y2in5nfabrzjahlbzl1xwyfczi-sage-with-env-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f62gd531wlccg8m9n4g5n1az7x31l98b-sage-tests-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6n44ml2181cfqzam10dgk5q11xbd5v0h-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6n44ml2181cfqzam10dgk5q11xbd5v0h-sage-8.3.drv' failed
```
