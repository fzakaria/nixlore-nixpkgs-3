From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.5 -> 1.0.6
Date: Wed, 19 Sep 2018 16:37:51 +0000
Message-ID: <46903.c422872036@nixpkgs.nixlore.dev>
In-Reply-To: <46903@nixpkgs.nixlore.dev>
References: <46903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46903#issuecomment-422872036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46903&attempt_id=dc5aafb5-3b40-4d9b-a882-7e0c46cfcff8)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/jv3kxkdjs5cmq9z2772zqwwlbp0jz2hw-brotli-1.0.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib
shrinking /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib/lib/libbrotlicommon.so.1.0.6
shrinking /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib/lib/libbrotlidec.so.1.0.6
shrinking /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib/lib/libbrotlienc.so.1.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib/lib
patching script interpreter paths in /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib
checking for references to /build in /nix/store/la5lqy2rbwzirvjrgph646jkr03yf9c4-brotli-1.0.6-lib...
/nix/store/3w6jxib0pcxdbdrqmxznxrdvsvavpvk3-brotli-1.0.6
```
