From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmpack: fix darwin build
Date: Mon, 20 Nov 2017 22:47:44 +0000
Message-ID: <31759.r77949052@nixpkgs.nixlore.dev>
In-Reply-To: <31759@nixpkgs.nixlore.dev>
References: <31759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31759#pullrequestreview-77949052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
installing
install flags: install PREFIX=\$\(out\) LUA_LIBDIR=\$\(out\)/lib/lua/5.2 LUA_INC=-I/nix/store/qfvnm0phz11skqzr1kp4kl92567bqrah-lua-5.2.3/include CFLAGS=-llua USE_SYSTEM_LUA=yes USE_SYSTEM_MPACK=yes MPACK_LUA_VERSION=5.2.3 LUA_CMOD_INSTALLDIR=\$\$out/lib/lua/5.2
clang -shared -llua -I/usr/include/lua5.2  lmpack.c -o mpack.so  -L/nix/store/j6sv33zmbxl143wh7a6jral3527vgiz0-libmpack-1.0.5/lib -lmpack
mkdir -p "$out/lib/lua/5.2"
install -Dm755 mpack.so "$out/lib/lua/5.2/mpack.so"
post-installation fixup
stripping (with flags -S) in /nix/store/0kivf60rd3jdv20b2lj32vw1nd1j1lfn-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99/lib
patching script interpreter paths in /nix/store/0kivf60rd3jdv20b2lj32vw1nd1j1lfn-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99
/nix/store/j6sv33zmbxl143wh7a6jral3527vgiz0-libmpack-1.0.5
/nix/store/0kivf60rd3jdv20b2lj32vw1nd1j1lfn-lua5.2-lua-mpack-1.0.7_ef025224a799066b818120fb1f30a308543a6e99
```
