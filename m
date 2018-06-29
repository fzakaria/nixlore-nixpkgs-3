From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 17:53:09 +0000
Message-ID: <42762.c401427498@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401427498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=e8b8ed3e-5014-4ff0-94e5-e05d9cb96f3c)

Attempted: gnome3.california, libical, xfce.orage, xfce4-13.orage

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0/doc to /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0/share/doc
Wrapping program /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0/bin/california
shrinking RPATHs of ELF executables and libraries in /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0
shrinking /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0/bin/.california-wrapped
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0/bin
patching script interpreter paths in /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0
checking for references to /build in /nix/store/v5ydzgv5h34fw8qndp408acljzq9y5j7-california-0.4.0...
```
