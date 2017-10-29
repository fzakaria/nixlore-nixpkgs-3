From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.0 -> 5.3.4
Date: Sun, 29 Oct 2017 21:50:57 +0000
Message-ID: <30928.r72711644@nixpkgs.nixlore.dev>
In-Reply-To: <30928@nixpkgs.nixlore.dev>
References: <30928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30928#pullrequestreview-72711644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
cd doc && cp -d lua.1 luac.1 /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/share/man/man1
ln -s -f liblua.5.3.4.dylib /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/lib/liblua.5.3.dylib
ln -s -f liblua.5.3.dylib /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/lib/liblua.dylib
post-installation fixup
gzipping man pages under /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/share/man/
stripping (with flags -S) in /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/lib  /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4/bin
patching script interpreter paths in /nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4
copying 1 paths...
copying path '/nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4'...
/nix/store/1n7bcj3763iajvdmr58xs22yx38ifni6-lua-5.3.4
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
