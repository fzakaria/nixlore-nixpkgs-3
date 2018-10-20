From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-icon-theme: 4.3.1 -> 5.0
Date: Sat, 20 Oct 2018 23:17:04 +0000
Message-ID: <48761.c431625368@nixpkgs.nixlore.dev>
In-Reply-To: <48761@nixpkgs.nixlore.dev>
References: <48761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48761#issuecomment-431625368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48761&attempt_id=e8733064-ac02-4afc-82a0-b28fcf82420f)

Attempted: elementary-icon-theme

Partial log (click to expand)
```
Running custom install script '/build/source/meson/symlink.py --src share/icons/elementary/cursors/left_ptr --dest share/icons/elementary/cursors/08e8e1c95fe2fc01f976f1e063a24ccd'
Running custom install script '/build/source/meson/symlink.py --src share/icons/elementary/cursors/left_ptr --dest share/icons/elementary/cursors/3ecb610c1bf2410f44200f48c40d3599'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgisns5hxsw153ay0d4q8bppy7sqqxpv-elementary-icon-theme-5.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mgisns5hxsw153ay0d4q8bppy7sqqxpv-elementary-icon-theme-5.0
checking for references to /build in /nix/store/mgisns5hxsw153ay0d4q8bppy7sqqxpv-elementary-icon-theme-5.0...
gtk-update-icon-cache: Cache file created successfully.
/nix/store/mgisns5hxsw153ay0d4q8bppy7sqqxpv-elementary-icon-theme-5.0
```
