From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.60 -> 10.80
Date: Sat, 24 Feb 2018 09:46:57 +0000
Message-ID: <35455.c368216000@nixpkgs.nixlore.dev>
In-Reply-To: <35455@nixpkgs.nixlore.dev>
References: <35455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35455#issuecomment-368216000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35455&attempt_id=129704b4-05a2-4703-929c-fccd1d454721)

Partial log (click to expand)
```
gzipping man pages under /nix/store/hljf79671d6caghf8ml4pkx1qc5dgyc8-perl-Image-ExifTool-10.80/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hljf79671d6caghf8ml4pkx1qc5dgyc8-perl-Image-ExifTool-10.80/lib  /nix/store/hljf79671d6caghf8ml4pkx1qc5dgyc8-perl-Image-ExifTool-10.80/bin 
patching script interpreter paths in /nix/store/hljf79671d6caghf8ml4pkx1qc5dgyc8-perl-Image-ExifTool-10.80
checking for references to /tmp/nix-build-perl-Image-ExifTool-10.80.drv-0 in /nix/store/hljf79671d6caghf8ml4pkx1qc5dgyc8-perl-Image-ExifTool-10.80...
shrinking RPATHs of ELF executables and libraries in /nix/store/8xmfyzjppmamsnhb3cd2k3w9jz1dyi2m-perl-Image-ExifTool-10.80-devdoc
gzipping man pages under /nix/store/8xmfyzjppmamsnhb3cd2k3w9jz1dyi2m-perl-Image-ExifTool-10.80-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8xmfyzjppmamsnhb3cd2k3w9jz1dyi2m-perl-Image-ExifTool-10.80-devdoc
checking for references to /tmp/nix-build-perl-Image-ExifTool-10.80.drv-0 in /nix/store/8xmfyzjppmamsnhb3cd2k3w9jz1dyi2m-perl-Image-ExifTool-10.80-devdoc...
```
