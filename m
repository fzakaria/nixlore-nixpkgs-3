From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 3.94 -> 3.95
Date: Mon, 27 Aug 2018 18:06:36 +0000
Message-ID: <45678.c416315340@nixpkgs.nixlore.dev>
In-Reply-To: <45678@nixpkgs.nixlore.dev>
References: <45678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45678#issuecomment-416315340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45678&attempt_id=2f632868-1dbb-496e-80bf-74b64ca4dfa1)

Attempted: upx

Partial log (click to expand)
```
make: Leaving directory '/build/upx-3.95-src/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95
shrinking /nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95/bin/upx
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95/bin
patching script interpreter paths in /nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95
checking for references to /build in /nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95...
/nix/store/y82syyj58k650p401brzxhgn89272yk1-upx-3.95
```
