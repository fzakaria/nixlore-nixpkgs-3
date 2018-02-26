From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.4 -> 2.5
Date: Mon, 26 Feb 2018 04:31:25 +0000
Message-ID: <35620.c368387393@nixpkgs.nixlore.dev>
In-Reply-To: <35620@nixpkgs.nixlore.dev>
References: <35620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35620#issuecomment-368387393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35620&attempt_id=88088f19-078a-4175-bd65-5fb65dd81481)

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-dico-2.5.drv-0/dico-2.5/grecs/tests'
make[3]: *** [Makefile:1212: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-dico-2.5.drv-0/dico-2.5/grecs'
make[2]: *** [Makefile:1165: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-dico-2.5.drv-0/dico-2.5/grecs'
make[1]: *** [Makefile:1283: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dico-2.5.drv-0/dico-2.5'
make: *** [Makefile:1214: all] Error 2
builder for '/nix/store/7wj1phm3b8p73m5dkwkk0pdw8mlsyfac-dico-2.5.drv' failed with exit code 2
error: build of '/nix/store/7wj1phm3b8p73m5dkwkk0pdw8mlsyfac-dico-2.5.drv' failed
```
