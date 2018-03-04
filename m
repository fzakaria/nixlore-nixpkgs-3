From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 14:06:09 +0000
Message-ID: <36289.c370231753@nixpkgs.nixlore.dev>
In-Reply-To: <36289@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#issuecomment-370231753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36289&attempt_id=6ad1294c-e5db-47a3-822e-559579f2d4ef)

Partial log (click to expand)
```
shrinking /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/lualib/rds/parser.so
shrinking /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/lualib/redis/parser.so
shrinking /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/lualib/cjson.so
shrinking /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/luajit/lib/libluajit-5.1.so.2.1.0
shrinking /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/luajit/bin/luajit-2.1.0-beta3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1/bin
patching script interpreter paths in /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1
checking for references to /build in /nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1...
/nix/store/nvj4sbq4acm7w3mshsgvwkrqj5wlggjd-openresty-1.13.6.1
```
