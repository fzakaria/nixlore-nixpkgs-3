From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.46 -> 0.6.47
Date: Thu, 26 Apr 2018 19:39:27 +0000
Message-ID: <39559.c384765160@nixpkgs.nixlore.dev>
In-Reply-To: <39559@nixpkgs.nixlore.dev>
References: <39559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39559#issuecomment-384765160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39559&attempt_id=6e3164ab-da36-4fed-bb4e-68d985e0e1ba)

Attempted: accountsservice

Partial log (click to expand)
```
Removing /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/share/gtk-doc
rmdir: failed to remove '/nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47
shrinking /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/libexec/.accounts-daemon-wrapped
shrinking /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/lib/libaccountsservice.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/lib  /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47/libexec
patching script interpreter paths in /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47
checking for references to /build in /nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47...
/nix/store/gd55py0d0scns044hqccrihgsv9k8g9r-accountsservice-0.6.47
```
