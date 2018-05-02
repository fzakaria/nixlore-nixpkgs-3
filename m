From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix warnings and bugs using patches from debian
Date: Wed, 02 May 2018 18:48:17 +0000
Message-ID: <39877.c386081640@nixpkgs.nixlore.dev>
In-Reply-To: <39877@nixpkgs.nixlore.dev>
References: <39877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39877#issuecomment-386081640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39877&attempt_id=57b59e32-3207-4ea0-9efb-2db5a00222f5)

Attempted: ltrace

Partial log (click to expand)
```
/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash: line 17: cd: aarch64: No such file or directory
make[3]: *** [Makefile:382: all-recursive] Error 1
make[3]: Leaving directory '/build/ltrace-0.7.3/sysdeps/linux-gnu'
make[2]: *** [Makefile:299: all-recursive] Error 1
make[2]: Leaving directory '/build/ltrace-0.7.3/sysdeps'
make[1]: *** [Makefile:741: all-recursive] Error 1
make[1]: Leaving directory '/build/ltrace-0.7.3'
make: *** [Makefile:447: all] Error 2
builder for '/nix/store/wrq6365r2ql9i29gyhzh18w3vrxda6cm-ltrace-0.7.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/wrq6365r2ql9i29gyhzh18w3vrxda6cm-ltrace-0.7.3.drv' failed
```
