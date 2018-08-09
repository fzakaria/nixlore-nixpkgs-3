From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: 6.0 -> 7.0
Date: Thu, 09 Aug 2018 19:40:34 +0000
Message-ID: <44666.c411873296@nixpkgs.nixlore.dev>
In-Reply-To: <44666@nixpkgs.nixlore.dev>
References: <44666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44666#issuecomment-411873296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44666&attempt_id=2e657312-f4f7-4294-ac8c-038274facf7f)

Attempted: virt-viewer

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bjkkdg29xm7chr5b7v00v9h9p9z15jrc-spice-gtk-0.35/lib  /nix/store/bjkkdg29xm7chr5b7v00v9h9p9z15jrc-spice-gtk-0.35/bin
patching script interpreter paths in /nix/store/bjkkdg29xm7chr5b7v00v9h9p9z15jrc-spice-gtk-0.35
checking for references to /build in /nix/store/bjkkdg29xm7chr5b7v00v9h9p9z15jrc-spice-gtk-0.35...
shrinking RPATHs of ELF executables and libraries in /nix/store/lqi6v7236rkfrb9axgisl6vc8br7g2c0-spice-gtk-0.35-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqi6v7236rkfrb9axgisl6vc8br7g2c0-spice-gtk-0.35-dev/lib
patching script interpreter paths in /nix/store/lqi6v7236rkfrb9axgisl6vc8br7g2c0-spice-gtk-0.35-dev
checking for references to /build in /nix/store/lqi6v7236rkfrb9axgisl6vc8br7g2c0-spice-gtk-0.35-dev...
cannot build derivation '/nix/store/livcw54hfsygh6w1zdnssfm7y9hdwjgm-virt-viewer-7.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/livcw54hfsygh6w1zdnssfm7y9hdwjgm-virt-viewer-7.0.drv' failed
```
