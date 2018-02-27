From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlp5: 7.03 -> 7.05
Date: Tue, 27 Feb 2018 08:48:46 +0000
Message-ID: <35548.c368790315@nixpkgs.nixlore.dev>
In-Reply-To: <35548@nixpkgs.nixlore.dev>
References: <35548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35548#issuecomment-368790315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35548&attempt_id=a650b961-10fa-4e03-8393-2040ea1f1de2)

Partial log (click to expand)
```
/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash: /bin/rm: No such file or directory
make[3]: *** [../../config/Makefile:24: versdep.cmo] Error 127
make[3]: Leaving directory '/tmp/nix-build-camlp5_transitional-7.05.drv-0/source/ocaml_src/lib'
make[2]: *** [Makefile:164: library_cold] Error 2
make[2]: Leaving directory '/tmp/nix-build-camlp5_transitional-7.05.drv-0/source'
make[1]: *** [Makefile:35: boot/camlp5] Error 2
make[1]: Leaving directory '/tmp/nix-build-camlp5_transitional-7.05.drv-0/source'
make: *** [Makefile:150: world.opt] Error 2
builder for ‘/nix/store/zp2id8g6xpfhy1f0dr1sm2fwy1fyl054-camlp5_transitional-7.05.drv’ failed with exit code 2
error: build of ‘/nix/store/k5m1x2a014glpqyv87hd1l4mz7svl7xv-camlp5-7.05.drv’, ‘/nix/store/zp2id8g6xpfhy1f0dr1sm2fwy1fyl054-camlp5_transitional-7.05.drv’ failed
```
