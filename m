From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Thu, 16 Aug 2018 17:53:34 +0000
Message-ID: <45123.c413630885@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-413630885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=bf001f5a-62ff-4669-8000-9421bcb0f44a)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml unstable/text-input/text-input-unstable-v3.xml '/nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16/share/wayland-protocols/unstable/text-input'
 /nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/mkdir -p '/nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16
checking for references to /build in /nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16...
/nix/store/jgnqh3svfw8d7dzkc7amai13iw2ajg89-wayland-protocols-1.16
```
