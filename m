From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.12.2 -> 0.12.3
Date: Sat, 10 Nov 2018 17:30:57 +0000
Message-ID: <50196.c437601012@nixpkgs.nixlore.dev>
In-Reply-To: <50196@nixpkgs.nixlore.dev>
References: <50196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50196#issuecomment-437601012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50196&attempt_id=42926fa6-28c9-4143-b120-630fe5778eaf)

Attempted: appstream

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3
shrinking /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3/lib/libappstream.so.0.12.2
shrinking /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3/bin/appstreamcli
gzipping man pages under /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3/lib  /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3/bin
patching script interpreter paths in /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3
checking for references to /build in /nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3...
/nix/store/12y7s4d6spjn1ghb5jfrp6f7da9ylair-appstream-0.12.3
```
