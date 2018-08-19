From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Sun, 19 Aug 2018 13:20:03 +0000
Message-ID: <45218.c414127386@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-414127386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=3c6bc64f-271a-45f4-89e8-db2eeefce037)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/sbin/ss
shrinking /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/sbin/ifstat
shrinking /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/sbin/lnstat
gzipping man pages under /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/lib  /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0
checking for references to /build in /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0...
moving /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/sbin/* to /nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0/bin
/nix/store/bw2cffndw4wljph95abrcyh6gs2iwwfd-iproute2-4.18.0
```
