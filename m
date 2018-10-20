From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-icon-theme: 4.3.1 -> 5.0
Date: Sat, 20 Oct 2018 23:16:18 +0000
Message-ID: <48761.c431625339@nixpkgs.nixlore.dev>
In-Reply-To: <48761@nixpkgs.nixlore.dev>
References: <48761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48761#issuecomment-431625339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48761&attempt_id=9008a067-b549-44c4-8070-a7e3182714b1)

Attempted: elementary-icon-theme

Partial log (click to expand)
```
Running custom install script '/build/source/meson/symlink.py --src share/icons/elementary/cursors/left_ptr --dest share/icons/elementary/cursors/08e8e1c95fe2fc01f976f1e063a24ccd'
Running custom install script '/build/source/meson/symlink.py --src share/icons/elementary/cursors/left_ptr --dest share/icons/elementary/cursors/3ecb610c1bf2410f44200f48c40d3599'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dg7j1ji02gr6ardp346dn10hmmcldpr0-elementary-icon-theme-5.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dg7j1ji02gr6ardp346dn10hmmcldpr0-elementary-icon-theme-5.0
checking for references to /build in /nix/store/dg7j1ji02gr6ardp346dn10hmmcldpr0-elementary-icon-theme-5.0...
gtk-update-icon-cache: Cache file created successfully.
/nix/store/dg7j1ji02gr6ardp346dn10hmmcldpr0-elementary-icon-theme-5.0
```
