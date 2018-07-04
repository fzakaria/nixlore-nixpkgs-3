From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-qtplugin: 0.12.0 -> 0.13.0
Date: Wed, 04 Jul 2018 05:10:46 +0000
Message-ID: <42984.c402364821@nixpkgs.nixlore.dev>
In-Reply-To: <42984@nixpkgs.nixlore.dev>
References: <42984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42984#issuecomment-402364821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42984&attempt_id=31364014-3275-45df-a1bf-84f8dabcd3ac)

Attempted: lxqt.lxqt-qtplugin

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0
shrinking /nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0/lib/qt-5.11/plugins/platformthemes/libqtlxqt.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0/lib
patching script interpreter paths in /nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0
checking for references to /build in /nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/l35zmmcn2dac8cg7c217fj48jr5w2l78-lxqt-qtplugin-0.13.0
```
