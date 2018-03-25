From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: fix build on Darwin
Date: Sun, 25 Mar 2018 17:38:56 +0000
Message-ID: <37775.c375988605@nixpkgs.nixlore.dev>
In-Reply-To: <37775@nixpkgs.nixlore.dev>
References: <37775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37775#issuecomment-375988605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37775&attempt_id=442fe31c-7c89-4019-9208-9c113e09e673)

Attempted: gnome2.gtksourceview

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5/share/gtk-doc
rmdir: failed to remove '/nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5
shrinking /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5/lib/libgtksourceview-2.0.so.0.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5/lib
patching script interpreter paths in /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5
checking for references to /build in /nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5...
/nix/store/bb3sqvw2sa70j2i9nnvidpp0ir1g3963-gtksourceview-2.10.5
```
