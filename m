From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.13 -> 0.7.14
Date: Sun, 11 Nov 2018 00:59:12 +0000
Message-ID: <50171.c437634496@nixpkgs.nixlore.dev>
In-Reply-To: <50171@nixpkgs.nixlore.dev>
References: <50171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50171#issuecomment-437634496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50171&attempt_id=e798b056-cb26-469d-93fa-9e32985cbe4a)

Attempted: gnome3.gpaste, gnome3.gnome-music, gnome3.polari, transporter

The following builds were skipped because they don't evaluate on aarch64-linux: fwupd

Partial log (click to expand)
```
shrinking /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/libexec/gpaste/.gpaste-daemon-wrapped
shrinking /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/libexec/gpaste/.gpaste-ui-wrapped
shrinking /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/bin/.gpaste-client-wrapped
shrinking /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/lib/libgpaste.so.11.0.1
gzipping man pages under /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/lib  /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/libexec  /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2/bin
patching script interpreter paths in /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2
checking for references to /build in /nix/store/r76yr3qrk10dalvyd9m2l2xzb97r9xl2-gpaste-3.28.2...
error: build of '/nix/store/ysfjbhs25s3y4skkh7za3fpss6gkzygn-Transporter-1.3.3.drv' failed
```
