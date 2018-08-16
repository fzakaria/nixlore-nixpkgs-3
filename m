From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Thu, 16 Aug 2018 08:35:28 +0000
Message-ID: <45094.c413469110@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413469110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=c5a1bd6f-eda3-4182-bd8e-14f7c2ba1933)

Attempted: libmspack, libtiff, libxml2, openssl_1_0_2, openssl_1_1_0

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rynmmpwacsa0kskz93niml9g35kxaj3i-openssl-1.1.0i/lib
patching script interpreter paths in /nix/store/rynmmpwacsa0kskz93niml9g35kxaj3i-openssl-1.1.0i
gzipping man pages under /nix/store/74rg348b8brn5rrc4lspvrl0a7nrxja6-openssl-1.1.0i-man/share/man/
strip is /nix/store/apq9nivzars5hkwfq4pwdwfp89rn3bnl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/74rg348b8brn5rrc4lspvrl0a7nrxja6-openssl-1.1.0i-man
/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha
/nix/store/9713js0cabnwqbkcknzb5w2jzqcmr6lv-libtiff-4.0.9-bin
/nix/store/07rh4zm9m4zp87zn01v6dchifp44dwq0-libxml2-2.9.7-bin
/nix/store/kkk9gp2kjlrishzsn64x723w6sz86d7c-openssl-1.0.2p-bin
/nix/store/dycwsdmhicxqba6b447mdqabkxz771cr-openssl-1.1.0i-bin
```
