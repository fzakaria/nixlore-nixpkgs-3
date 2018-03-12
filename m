From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-color-manager: init at 3.26.0
Date: Mon, 12 Mar 2018 00:13:14 +0000
Message-ID: <36728.c372162456@nixpkgs.nixlore.dev>
In-Reply-To: <36728@nixpkgs.nixlore.dev>
References: <36728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36728#issuecomment-372162456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36728&attempt_id=ee878713-cd96-40c3-a22f-01dce6ba39e9)

Attempted: gnome3.gnome-control-center

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2
shrinking /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/bin/.gnome-control-center-wrapped
shrinking /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/libexec/.cc-remote-login-helper-wrapped
shrinking /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/libexec/.gnome-control-center-search-provider-wrapped
gzipping man pages under /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/libexec  /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2/bin
patching script interpreter paths in /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2
checking for references to /build in /nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2...
/nix/store/658jbbkb2799301n855bwlgv4ppawdmh-gnome-control-center-3.26.2
```
