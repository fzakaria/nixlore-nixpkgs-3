From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 22:08:55 +0000
Message-ID: <42310.c398913528@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398913528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=f5b441fb-0120-4379-b0b5-4fa092d4406e)

Attempted: lxqt.pavucontrol-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0
shrinking /nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0/bin/pavucontrol-qt
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0/bin
patching script interpreter paths in /nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0
checking for references to /build in /nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/gbq6lv4rswwxd23q37s6f4h876h1hsc1-pavucontrol-qt-0.4.0
```
