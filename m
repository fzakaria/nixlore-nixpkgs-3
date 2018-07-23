From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Mon, 23 Jul 2018 20:16:49 +0000
Message-ID: <43992.c407186746@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407186746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43992&attempt_id=9f71c89b-8598-4201-9d19-a02490609b13)

Attempted: gnome3.gdm, gnome3.gnome-session, gnome3.gpaste

Partial log (click to expand)
```
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/aw3hz1qsfas7hdnpqr8s27zzjnwlgv8g-cheese-3.28.0-man
checking for references to /build in /nix/store/aw3hz1qsfas7hdnpqr8s27zzjnwlgv8g-cheese-3.28.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/bbrqw0s42lcfk6fr2rn213hj11hnl41d-cheese-3.28.0-devdoc
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bbrqw0s42lcfk6fr2rn213hj11hnl41d-cheese-3.28.0-devdoc
checking for references to /build in /nix/store/bbrqw0s42lcfk6fr2rn213hj11hnl41d-cheese-3.28.0-devdoc...
cannot build derivation '/nix/store/vsysn71qypglwai1slisdjsi6sd80mgd-gnome-control-center-3.28.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4zg3d8a52r9534a6y43di3p8s3afg7rc-gpaste-3.28.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4zg3d8a52r9534a6y43di3p8s3afg7rc-gpaste-3.28.2.drv', '/nix/store/8vj9kcg09n2nm17c3n5jwidq8znl9f7z-gnome-session-3.28.1.drv' failed
```
