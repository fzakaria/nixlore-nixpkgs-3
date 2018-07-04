From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-qtplugin: 0.12.0 -> 0.13.0
Date: Wed, 04 Jul 2018 05:10:20 +0000
Message-ID: <42984.c402364766@nixpkgs.nixlore.dev>
In-Reply-To: <42984@nixpkgs.nixlore.dev>
References: <42984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42984#issuecomment-402364766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42984&attempt_id=a264b49c-3900-449c-8721-484099c0ffeb)

Attempted: lxqt.lxqt-qtplugin

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0
shrinking /nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0/lib/qt-5.11/plugins/platformthemes/libqtlxqt.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0/lib
patching script interpreter paths in /nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0
checking for references to /build in /nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/rdhk3pfn2f2fj1sha4v5l459cg8gb6ip-lxqt-qtplugin-0.13.0
```
