From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.5 -> 2.6
Date: Fri, 31 Aug 2018 02:25:36 +0000
Message-ID: <45837.c417530373@nixpkgs.nixlore.dev>
In-Reply-To: <45837@nixpkgs.nixlore.dev>
References: <45837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45837#issuecomment-417530373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45837&attempt_id=b0154a7f-8a16-4e2a-8473-b4d72d9cf36c)

Attempted: dico

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-dico-2.6.drv-0/dico-2.6/grecs/tests'
make[3]: *** [Makefile:1223: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-dico-2.6.drv-0/dico-2.6/grecs'
make[2]: *** [Makefile:1177: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-dico-2.6.drv-0/dico-2.6/grecs'
make[1]: *** [Makefile:1296: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dico-2.6.drv-0/dico-2.6'
make: *** [Makefile:1226: all] Error 2
builder for '/nix/store/2yhxx76547048szcxz0016a7s7kc1ib4-dico-2.6.drv' failed with exit code 2
error: build of '/nix/store/2yhxx76547048szcxz0016a7s7kc1ib4-dico-2.6.drv' failed
```
