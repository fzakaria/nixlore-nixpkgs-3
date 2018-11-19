From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 01:25:32 +0000
Message-ID: <50527.c439745507@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439745507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=af44307f-976e-484c-9d92-99e32d650b5e)

Attempted: glib, meson, ninja

Partial log (click to expand)
```
bootstrap complete.  rebuilding...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxzwfwsjsbqvsbf8bgyi92w24vamdrdh-ninja-1.8.2
shrinking /nix/store/sxzwfwsjsbqvsbf8bgyi92w24vamdrdh-ninja-1.8.2/bin/ninja
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxzwfwsjsbqvsbf8bgyi92w24vamdrdh-ninja-1.8.2/bin
patching script interpreter paths in /nix/store/sxzwfwsjsbqvsbf8bgyi92w24vamdrdh-ninja-1.8.2
checking for references to /build/ in /nix/store/sxzwfwsjsbqvsbf8bgyi92w24vamdrdh-ninja-1.8.2...
error: build of '/nix/store/zyh2zgqv8zqvnzbirwh2asqzcrjhrji2-meson-0.48.2.drv' failed
```
