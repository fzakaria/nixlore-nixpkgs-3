From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge: add patch for libtorrent >=0.16 compat
Date: Fri, 15 Jun 2018 01:36:58 +0000
Message-ID: <42045.c397487741@nixpkgs.nixlore.dev>
In-Reply-To: <42045@nixpkgs.nixlore.dev>
References: <42045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42045#issuecomment-397487741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42045&attempt_id=b54a1788-7819-44e2-9a3c-fc38066cc705)

Attempted: deluge

Partial log (click to expand)
```
shrinking /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/lib/python2.7/site-packages/gtk-2.0/pangocairo.so
shrinking /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/lib/python2.7/site-packages/gtk-2.0/pango.so
shrinking /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/lib/python2.7/site-packages/gtk-2.0/atk.so
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/lib  /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/bin
patching script interpreter paths in /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0
checking for references to /build in /nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0...
wrapping `/nix/store/blhcnz0k2bxqfy1g41cklwahdr9njxvl-python2.7-pygtk-2.24.0/bin/pygtk-demo'...
cannot build derivation '/nix/store/i7rfa09wrh7lphmyhrss0qizdwz8zr94-python2.7-deluge-1.3.15.drv': 4 dependencies couldn't be built
error: build of '/nix/store/i7rfa09wrh7lphmyhrss0qizdwz8zr94-python2.7-deluge-1.3.15.drv' failed
```
