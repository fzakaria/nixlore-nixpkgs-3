From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: fix build on Darwin
Date: Sun, 25 Mar 2018 17:39:17 +0000
Message-ID: <37775.c375988627@nixpkgs.nixlore.dev>
In-Reply-To: <37775@nixpkgs.nixlore.dev>
References: <37775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37775#issuecomment-375988627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37775&attempt_id=d087c7a8-5cfc-49fc-86ff-652a0e439a7e)

Attempted: gnome2.gtksourceview

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5/share/gtk-doc
rmdir: failed to remove '/nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5
shrinking /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5/lib/libgtksourceview-2.0.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5/lib
patching script interpreter paths in /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5
checking for references to /build in /nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5...
/nix/store/f2gkzd829f4j30pyvjmyi4cr82dhw1yw-gtksourceview-2.10.5
```
