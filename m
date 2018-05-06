From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 21:20:12 +0000
Message-ID: <40040.c386914987@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-386914987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=0bb44e12-b9ef-41f3-8a55-daed7624bb2e)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/py8knivm02i2kzrcd2idyrz1g20c9hx9-curl-7.59.0-devdoc
gzipping man pages under /nix/store/py8knivm02i2kzrcd2idyrz1g20c9hx9-curl-7.59.0-devdoc/share/man/
patching script interpreter paths in /nix/store/py8knivm02i2kzrcd2idyrz1g20c9hx9-curl-7.59.0-devdoc
checking for references to /build in /nix/store/py8knivm02i2kzrcd2idyrz1g20c9hx9-curl-7.59.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/b5wsgg7r7l9m12j9gc3k78mad4ixma34-curl-7.59.0-debug
patching script interpreter paths in /nix/store/b5wsgg7r7l9m12j9gc3k78mad4ixma34-curl-7.59.0-debug
checking for references to /build in /nix/store/b5wsgg7r7l9m12j9gc3k78mad4ixma34-curl-7.59.0-debug...
building '/nix/store/wid28dcdcx7p71nj5kjdjg6ir881lh1m-gnu-config-2016-12-31.drv'...
/nix/store/407vqprpayapafi3jgjpyn2s3snbhld5-binutils-wrapper-2.30
/nix/store/xnzmxzyq3ahkj1ksd2p3rzyrgfsl22fn-gnu-config-2016-12-31
```
