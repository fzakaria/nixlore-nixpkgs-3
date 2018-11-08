From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add licenses
Date: Thu, 08 Nov 2018 20:41:02 +0000
Message-ID: <49937.c437148021@nixpkgs.nixlore.dev>
In-Reply-To: <49937@nixpkgs.nixlore.dev>
References: <49937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49937#issuecomment-437148021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49937&attempt_id=c11f5e5b-c235-49b8-9189-295d23fd74fe)

Attempted: cwebbin, eggdbus, ltrace, parse-cli-bin, peg, tie, tradcpp, xcbuild

Partial log (click to expand)
```
/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash: line 17: cd: aarch64: No such file or directory
make[3]: *** [Makefile:382: all-recursive] Error 1
make[3]: Leaving directory '/build/ltrace-0.7.3/sysdeps/linux-gnu'
make[2]: *** [Makefile:299: all-recursive] Error 1
make[2]: Leaving directory '/build/ltrace-0.7.3/sysdeps'
make[1]: *** [Makefile:741: all-recursive] Error 1
make[1]: Leaving directory '/build/ltrace-0.7.3'
make: *** [Makefile:447: all] Error 2
builder for '/nix/store/q572yxkiv3mf4znhs4if2cicp6lvh8ay-ltrace-0.7.3.drv' failed with exit code 2
error: build of '/nix/store/q572yxkiv3mf4znhs4if2cicp6lvh8ay-ltrace-0.7.3.drv' failed
```
