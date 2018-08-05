From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Sun, 05 Aug 2018 20:40:19 +0000
Message-ID: <44520.c410546425@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410546425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44520&attempt_id=68cfe9b6-e3a4-4fb3-af88-de0d31cbd240)

Attempted: appimagekit

Partial log (click to expand)
```
'./util.h' -> '/nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009/include/util.h'
'./xattr.h' -> '/nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009/include/xattr.h'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009/lib
patching script interpreter paths in /nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009
checking for references to /build in /nix/store/f6sqy0v4fynkgy2zi2zw1pv4f9bfrjsf-squashfuse-20161009...
cannot build derivation '/nix/store/j2p8fa11v14vmzsknhyji0sb8zi9sfhn-appimagekit-20180727.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j2p8fa11v14vmzsknhyji0sb8zi9sfhn-appimagekit-20180727.drv' failed
```
