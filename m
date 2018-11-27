From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: fix cross compilation
Date: Tue, 27 Nov 2018 16:21:36 +0000
Message-ID: <51118.c442120841@nixpkgs.nixlore.dev>
In-Reply-To: <51118@nixpkgs.nixlore.dev>
References: <51118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51118#issuecomment-442120841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51118&attempt_id=4f00aaa4-4dec-44ee-826b-7b507122f6f3)

Attempted: mkpasswd

Partial log (click to expand)
```
install -m 0644 mkpasswd.1 /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0
shrinking /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0/bin/mkpasswd
gzipping man pages under /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0/bin
patching script interpreter paths in /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0
checking for references to /build in /nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0...
/nix/store/gxv22g020ndlif6l0h3zhvw0kjs7dj99-mkpasswd-5.4.0
```
