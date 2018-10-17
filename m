From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwacom: 0.29 -> 0.31
Date: Wed, 17 Oct 2018 10:51:07 +0000
Message-ID: <48381.c430582023@nixpkgs.nixlore.dev>
In-Reply-To: <48381@nixpkgs.nixlore.dev>
References: <48381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48381#issuecomment-430582023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48381&attempt_id=5b68e1a9-ac4e-45c7-a951-9c006118febb)

Attempted: libwacom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31
shrinking /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31/bin/libwacom-list-local-devices
shrinking /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31/lib/libwacom.so.2.6.1
gzipping man pages under /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31/lib  /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31/bin
patching script interpreter paths in /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31
checking for references to /build in /nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31...
/nix/store/89mqs6rfhpl8hghgvx1ihaggm9wn6hlv-libwacom-0.31
```
