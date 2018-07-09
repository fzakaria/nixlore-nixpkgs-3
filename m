From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.14 -> 1.15
Date: Mon, 09 Jul 2018 15:12:46 +0000
Message-ID: <43151.c403513847@nixpkgs.nixlore.dev>
In-Reply-To: <43151@nixpkgs.nixlore.dev>
References: <43151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43151#issuecomment-403513847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43151&attempt_id=f81f27e2-ef2c-4358-8a6b-907eb6c81087)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15/share/wayland-protocols/unstable/text-input'
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/mkdir -p '/nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15
checking for references to /build in /nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15...
/nix/store/2rbqcp8ky1wv3rpqbmwqasn9s4gd673w-wayland-protocols-1.15
```
