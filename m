From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Mon, 06 Aug 2018 14:48:40 +0000
Message-ID: <44447.c410734200@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-410734200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=eac9e2f7-6fbe-4978-add0-397f72fb886e)

Attempted: file, glib, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.objc4, hydra

Partial log (click to expand)
```
/nix/store/vi0n708xryrbdzimifd74qi0ig337r4j-pulseaudio-12.2/bin/start-pulseaudio-x11: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/vi0n708xryrbdzimifd74qi0ig337r4j-pulseaudio-12.2/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vi0n708xryrbdzimifd74qi0ig337r4j-pulseaudio-12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/3i8kij5fzfqpk57ygxy2kwgnf9s9xx0n-pulseaudio-12.2-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3i8kij5fzfqpk57ygxy2kwgnf9s9xx0n-pulseaudio-12.2-dev/lib
patching script interpreter paths in /nix/store/3i8kij5fzfqpk57ygxy2kwgnf9s9xx0n-pulseaudio-12.2-dev
checking for references to /build in /nix/store/3i8kij5fzfqpk57ygxy2kwgnf9s9xx0n-pulseaudio-12.2-dev...
cannot build derivation '/nix/store/fyv7v47454c5zv2992yg0gxnvmg3kmw6-paprefs-1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fyv7v47454c5zv2992yg0gxnvmg3kmw6-paprefs-1.0.drv' failed
```
