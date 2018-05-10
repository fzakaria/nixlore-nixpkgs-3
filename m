From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 15:53:36 +0000
Message-ID: <40276.c388096920@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-388096920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=c7d92a5e-6987-4b0b-bebf-328db80c8033)

Attempted: cscope, fossil, yacas

Partial log (click to expand)
```
-- Installing: /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/share/yacas/tests/transforms.yts
-- Installing: /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/share/yacas/tests/test-yacas
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1
shrinking /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/bin/yacas
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/lib  /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/bin
patching script interpreter paths in /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1
/nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1/share/yacas/tests/test-yacas: interpreter directive changed from " /bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/lkij7hgwxvsshyxgkqjp62z1dzzs9ina-yacas-1.6.1...
```
