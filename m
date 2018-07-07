From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.14 -> 1.15
Date: Sat, 07 Jul 2018 22:12:32 +0000
Message-ID: <43151.c403246114@nixpkgs.nixlore.dev>
In-Reply-To: <43151@nixpkgs.nixlore.dev>
References: <43151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43151#issuecomment-403246114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43151&attempt_id=fc98edea-714e-4b6a-987d-d62552466916)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15/share/wayland-protocols/unstable/text-input'
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/mkdir -p '/nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15
checking for references to /build in /nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15...
/nix/store/acbjqscvbj2a369m2cmx5waxpab9b3fp-wayland-protocols-1.15
```
