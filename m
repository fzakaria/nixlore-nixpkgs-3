From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Thu, 16 Aug 2018 18:19:07 +0000
Message-ID: <45123.c413638626@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-413638626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=326685dd-972f-4c54-8bd2-13f069a40414)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/73bzcx8fdmxr7dl6170kdxpblv9zygdm-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml unstable/text-input/text-input-unstable-v3.xml '/nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16/share/wayland-protocols/unstable/text-input'
 /nix/store/73bzcx8fdmxr7dl6170kdxpblv9zygdm-coreutils-8.29/bin/mkdir -p '/nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/73bzcx8fdmxr7dl6170kdxpblv9zygdm-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16
strip is /nix/store/pw5hlidqwhzhdwll1m7asbhqqlmxssq6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16
checking for references to /build in /nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16...
/nix/store/i3j2svx0bg7vp36j2ixl519jfacvvbay-wayland-protocols-1.16
```
