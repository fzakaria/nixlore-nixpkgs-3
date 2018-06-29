From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.80 -> 11.01
Date: Fri, 29 Jun 2018 08:26:37 +0000
Message-ID: <42757.c401285870@nixpkgs.nixlore.dev>
In-Reply-To: <42757@nixpkgs.nixlore.dev>
References: <42757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42757#issuecomment-401285870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42757&attempt_id=151f70b8-fed1-45f8-8991-5deaf42f56c7)

Attempted: exiftool

Partial log (click to expand)
```
gzipping man pages under /nix/store/sggf1hydlhnwvr0n1kqm539k4g9bxv3n-perl-Image-ExifTool-11.01/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sggf1hydlhnwvr0n1kqm539k4g9bxv3n-perl-Image-ExifTool-11.01/lib  /nix/store/sggf1hydlhnwvr0n1kqm539k4g9bxv3n-perl-Image-ExifTool-11.01/bin
patching script interpreter paths in /nix/store/sggf1hydlhnwvr0n1kqm539k4g9bxv3n-perl-Image-ExifTool-11.01
checking for references to /build in /nix/store/sggf1hydlhnwvr0n1kqm539k4g9bxv3n-perl-Image-ExifTool-11.01...
shrinking RPATHs of ELF executables and libraries in /nix/store/5qrr4gi218playfgfhdl83n5av5576b2-perl-Image-ExifTool-11.01-devdoc
gzipping man pages under /nix/store/5qrr4gi218playfgfhdl83n5av5576b2-perl-Image-ExifTool-11.01-devdoc/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5qrr4gi218playfgfhdl83n5av5576b2-perl-Image-ExifTool-11.01-devdoc
checking for references to /build in /nix/store/5qrr4gi218playfgfhdl83n5av5576b2-perl-Image-ExifTool-11.01-devdoc...
```
