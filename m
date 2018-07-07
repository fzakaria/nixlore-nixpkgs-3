From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.14 -> 1.15
Date: Sat, 07 Jul 2018 22:12:30 +0000
Message-ID: <43151.c403246111@nixpkgs.nixlore.dev>
In-Reply-To: <43151@nixpkgs.nixlore.dev>
References: <43151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43151#issuecomment-403246111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43151&attempt_id=99d3fc96-653b-4dbf-8269-cfc941ef3d9b)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15/share/wayland-protocols/unstable/text-input'
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/mkdir -p '/nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15
checking for references to /build in /nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15...
/nix/store/8bxhbp4dxhkf114igs0lg7y1xdb5cifm-wayland-protocols-1.15
```
