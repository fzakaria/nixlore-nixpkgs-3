From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 0.99.1 -> 0.99.2
Date: Wed, 04 Jul 2018 09:06:29 +0000
Message-ID: <43011.c402415568@nixpkgs.nixlore.dev>
In-Reply-To: <43011@nixpkgs.nixlore.dev>
References: <43011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43011#issuecomment-402415568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43011&attempt_id=1b0cf5d3-150d-48ed-ab41-53cfb0553361)

Attempted: flatpak

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/96iz3a5ndbzi0mfir0hvk3dbrriz73sb-flatpak-0.99.2-doc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/96iz3a5ndbzi0mfir0hvk3dbrriz73sb-flatpak-0.99.2-doc
checking for references to /build in /nix/store/96iz3a5ndbzi0mfir0hvk3dbrriz73sb-flatpak-0.99.2-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/xy6m8gg653cgq2m5l7ixxq6bml2viaiq-flatpak-0.99.2-installedTests
shrinking /nix/store/xy6m8gg653cgq2m5l7ixxq6bml2viaiq-flatpak-0.99.2-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy6m8gg653cgq2m5l7ixxq6bml2viaiq-flatpak-0.99.2-installedTests/libexec
patching script interpreter paths in /nix/store/xy6m8gg653cgq2m5l7ixxq6bml2viaiq-flatpak-0.99.2-installedTests
checking for references to /build in /nix/store/xy6m8gg653cgq2m5l7ixxq6bml2viaiq-flatpak-0.99.2-installedTests...
```
