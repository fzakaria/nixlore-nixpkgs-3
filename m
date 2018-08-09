From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Thu, 09 Aug 2018 09:25:31 +0000
Message-ID: <44447.c411695817@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-411695817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=573157f5-9b6a-405d-93d4-770de49942f9)

Attempted: file, glib, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.objc4, hydra

Partial log (click to expand)
```
/nix/store/fadz5yjl4h2scw9zpgy6wpc0vhnv88x7-pulseaudio-12.2/bin/start-pulseaudio-x11: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/fadz5yjl4h2scw9zpgy6wpc0vhnv88x7-pulseaudio-12.2/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fadz5yjl4h2scw9zpgy6wpc0vhnv88x7-pulseaudio-12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/qnmrl8dfmiywpz3hsllikk331jn0vb89-pulseaudio-12.2-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnmrl8dfmiywpz3hsllikk331jn0vb89-pulseaudio-12.2-dev/lib
patching script interpreter paths in /nix/store/qnmrl8dfmiywpz3hsllikk331jn0vb89-pulseaudio-12.2-dev
checking for references to /build in /nix/store/qnmrl8dfmiywpz3hsllikk331jn0vb89-pulseaudio-12.2-dev...
cannot build derivation '/nix/store/vidj4ls9cfl42s4kqj9b23wyx5pmn5v0-paprefs-1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vidj4ls9cfl42s4kqj9b23wyx5pmn5v0-paprefs-1.0.drv' failed
```
