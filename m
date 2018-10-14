From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-glib: 1.0.0 -> 2.0.0
Date: Sun, 14 Oct 2018 12:21:08 +0000
Message-ID: <48394.c429621964@nixpkgs.nixlore.dev>
In-Reply-To: <48394@nixpkgs.nixlore.dev>
References: <48394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48394#issuecomment-429621964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48394&attempt_id=a972ee71-1cf7-4c7e-9b1e-74c4a80c7443)

Attempted: libvirt-glib

Partial log (click to expand)
```
shrinking /nix/store/d862whzf22xpbgpqgf6mvwn5fvd7gwrr-libvirt-glib-2.0.0/lib/libvirt-gconfig-1.0.so.0.2000.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d862whzf22xpbgpqgf6mvwn5fvd7gwrr-libvirt-glib-2.0.0/lib
patching script interpreter paths in /nix/store/d862whzf22xpbgpqgf6mvwn5fvd7gwrr-libvirt-glib-2.0.0
checking for references to /build in /nix/store/d862whzf22xpbgpqgf6mvwn5fvd7gwrr-libvirt-glib-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/92iglvsqzzgwpd4h8a4ax65jmzl5gkwq-libvirt-glib-2.0.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92iglvsqzzgwpd4h8a4ax65jmzl5gkwq-libvirt-glib-2.0.0-dev/lib
patching script interpreter paths in /nix/store/92iglvsqzzgwpd4h8a4ax65jmzl5gkwq-libvirt-glib-2.0.0-dev
checking for references to /build in /nix/store/92iglvsqzzgwpd4h8a4ax65jmzl5gkwq-libvirt-glib-2.0.0-dev...
```
