From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.14.3 -> 1.14.4
Date: Thu, 09 Aug 2018 02:40:09 +0000
Message-ID: <44796.c411618282@nixpkgs.nixlore.dev>
In-Reply-To: <44796@nixpkgs.nixlore.dev>
References: <44796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44796#issuecomment-411618282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44796&attempt_id=9d8697fe-9546-476c-abc0-fda7e665ac1b)

Attempted: c-blosc

Partial log (click to expand)
```
-- Installing: /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4/lib/libblosc.so
-- Installing: /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4/lib/libblosc.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4
shrinking /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4/lib/libblosc.so.1.14.4
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4/lib
patching script interpreter paths in /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4
checking for references to /build in /nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4...
/nix/store/8cpp3hwxc0brrp50x4ys6lq81gmmy2cw-c-blosc-1.14.4
```
