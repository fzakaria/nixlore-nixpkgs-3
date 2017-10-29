From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-scrypt: init at 1.2
Date: Sun, 29 Oct 2017 21:54:37 +0000
Message-ID: <30930.r72711763@nixpkgs.nixlore.dev>
In-Reply-To: <30930@nixpkgs.nixlore.dev>
References: <30930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30930#pullrequestreview-72711763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system: x86_64-linux

```
installing
install flags: install SHELL=/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash PREFIX=\$\(out\) LUA_LIBDIR=\$\(out\)/lib/lua/5.2 LUA_INC=-I/nix/store/nji219mfmlyxysqll64mdd8vjcaqb9zd-lua-5.2.3/include CFLAGS+=-DTRUST_LIBSCRYPT_SALT_GEN INST_LIBDIR=/nix/store/5js2mgj5l1dq6g6jsi79hk6bzh39w9hq-lua5.2-lua-scrypt-1.2/lib/lua/5.2 INST_LUADIR=/nix/store/5js2mgj5l1dq6g6jsi79hk6bzh39w9hq-lua5.2-lua-scrypt-1.2/share/lua/5.2 LUA_BINDIR=/nix/store/5js2mgj5l1dq6g6jsi79hk6bzh39w9hq-lua5.2-lua-scrypt-1.2/bin LUA_INCDIR=-I/nix/store/nji219mfmlyxysqll64mdd8vjcaqb9zd-lua-5.2.3/include LUA_LIBDIR=-L/nix/store/nji219mfmlyxysqll64mdd8vjcaqb9zd-lua-5.2.3/lib
lua-scrypt: Lua 5.2 package name on this system is lua
lua-scrypt: Lua 5.1 could not be found, so lua-scrypt was not installed for it.
ln -s -f scrypt-5.2.so scrypt.so
/usr/bin/install -d /nix/store/5js2mgj5l1dq6g6jsi79hk6bzh39w9hq-lua5.2-lua-scrypt-1.2/lib/lua/5.2
/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash: /usr/bin/install: No such file or directory
make: *** [Makefile:48: lua-5.2-install] Error 127
builder for ‘/nix/store/md8r9ylvc3f6kmw213jcvwxjxpigksma-lua5.2-lua-scrypt-1.2.drv’ failed with exit code 2
error: build of ‘/nix/store/md8r9ylvc3f6kmw213jcvwxjxpigksma-lua5.2-lua-scrypt-1.2.drv’ failed
```
