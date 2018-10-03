From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 0.3.0 -> 0.3.1
Date: Wed, 03 Oct 2018 19:41:18 +0000
Message-ID: <47798.c426772443@nixpkgs.nixlore.dev>
In-Reply-To: <47798@nixpkgs.nixlore.dev>
References: <47798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47798#issuecomment-426772443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47798&attempt_id=624d3bc9-6bc0-46ca-b155-ceceb2c86a8b)

Attempted: girara

Partial log (click to expand)
```
Running custom install script '/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3.6m /nix/store/j7ddr9idkwi5viaq1gam4wv09frh9297-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=libgirara-gtk3-3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1
shrinking /nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1/lib/libgirara-gtk3.so.3.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1/lib
patching script interpreter paths in /nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1
checking for references to /build in /nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1...
/nix/store/skzyldaa3mf0dvpanvl64bzycicnb7z4-girara-0.3.1
```
