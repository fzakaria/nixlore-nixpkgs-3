From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 8.1.0 -> 8.2.0
Date: Thu, 09 Aug 2018 03:53:23 +0000
Message-ID: <44799.c411628538@nixpkgs.nixlore.dev>
In-Reply-To: <44799@nixpkgs.nixlore.dev>
References: <44799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44799#issuecomment-411628538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44799&attempt_id=4894f053-8074-4884-9d73-04dfa974a3a1)

Attempted: avrgcc

Partial log (click to expand)
```
gzipping man pages under /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/bin  /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/libexec
patching script interpreter paths in /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0
/nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0...
moving /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/lib64/* to /nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0/lib
/nix/store/0dxhfigy213idmr7xr198fpwrg7gfjvy-avr-gcc-8.2.0
```
