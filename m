From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.13 -> 1.14
Date: Fri, 11 May 2018 03:33:21 +0000
Message-ID: <40312.c388249913@nixpkgs.nixlore.dev>
In-Reply-To: <40312@nixpkgs.nixlore.dev>
References: <40312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40312#issuecomment-388249913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40312&attempt_id=53de9e93-5833-4fa6-ae34-a4ec176c8a57)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/k6pzkhdivfd205wg942m98n198pklhg3-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14/share/wayland-protocols/unstable/text-input'
 /nix/store/k6pzkhdivfd205wg942m98n198pklhg3-coreutils-8.29/bin/mkdir -p '/nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/k6pzkhdivfd205wg942m98n198pklhg3-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14
checking for references to /build in /nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14...
/nix/store/rr3b7q78vvmg3dw1lxzj2nphixvirs64-wayland-protocols-1.14
```
