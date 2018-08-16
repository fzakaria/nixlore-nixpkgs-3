From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Thu, 16 Aug 2018 17:53:14 +0000
Message-ID: <45123.c413630784@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-413630784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=893e7f2a-ca3f-4ed3-9c8e-22a08faad2da)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml unstable/text-input/text-input-unstable-v3.xml '/nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16/share/wayland-protocols/unstable/text-input'
 /nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/mkdir -p '/nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16
checking for references to /build in /nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16...
/nix/store/9w38vv0slzcpgz8g6lbfqyrgqzk0qkmx-wayland-protocols-1.16
```
