From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.4 -> 5.3.5
Date: Mon, 16 Jul 2018 21:27:48 +0000
Message-ID: <43643.c405387596@nixpkgs.nixlore.dev>
In-Reply-To: <43643@nixpkgs.nixlore.dev>
References: <43643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43643#issuecomment-405387596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43643&attempt_id=02a10519-bd52-41e8-8109-508ad0cc5b77)

Attempted: lua5_3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5
shrinking /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/bin/luac
shrinking /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/bin/lua
shrinking /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/lib/liblua.so.5.3.5
gzipping man pages under /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/lib  /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5/bin 
patching script interpreter paths in /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5
checking for references to /tmp/nix-build-lua-5.3.5.drv-0 in /nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5...
/nix/store/r2nn9sn4wirh5fry40l9gmcvfh99r5xr-lua-5.3.5
```
