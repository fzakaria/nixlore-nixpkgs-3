From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabar: fix build
Date: Thu, 21 Jun 2018 22:02:16 +0000
Message-ID: <42346.c399257498@nixpkgs.nixlore.dev>
In-Reply-To: <42346@nixpkgs.nixlore.dev>
References: <42346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42346#issuecomment-399257498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42346&attempt_id=15be06a8-6cca-4ab4-aab2-67a2ad76b6ed)

Attempted: yabar

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0
shrinking /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0/bin/yabar
gzipping man pages under /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0/bin
patching script interpreter paths in /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0
checking for references to /build in /nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0...
/nix/store/32pp4fyar8srlch0zggvw67d992xy6iy-yabar-0.4.0
```
