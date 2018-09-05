From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: Added flag for cddaSupport to play Audio CDs
Date: Wed, 05 Sep 2018 16:11:52 +0000
Message-ID: <46035.c418789305@nixpkgs.nixlore.dev>
In-Reply-To: <46035@nixpkgs.nixlore.dev>
References: <46035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46035#issuecomment-418789305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46035&attempt_id=d5a8c763-61cd-4db0-9e0d-3a79638acffe)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0
shrinking /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0/lib  /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0
checking for references to /build in /nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0...
/nix/store/7321hjw448d2kl6i53x527r7n9as5lyx-mpv-0.29.0
```
