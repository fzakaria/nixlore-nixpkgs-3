From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.0 -> 5.3.4
Date: Sun, 29 Oct 2017 21:51:06 +0000
Message-ID: <30928.r72711653@nixpkgs.nixlore.dev>
In-Reply-To: <30928@nixpkgs.nixlore.dev>
References: <30928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30928#pullrequestreview-72711653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4
shrinking /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/lib/liblua.so.5.3.4
shrinking /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/bin/lua
shrinking /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/bin/luac
gzipping man pages under /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/share/man/
stripping (with flags -S) in /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/lib  /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4/bin
patching script interpreter paths in /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4
checking for references to /tmp/nix-build-lua-5.3.4.drv-0 in /nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4...
/nix/store/6sxgflyyfq6sfmqpgn80bmv85vxw94zp-lua-5.3.4
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
