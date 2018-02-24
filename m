From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.60 -> 10.80
Date: Sat, 24 Feb 2018 09:47:46 +0000
Message-ID: <35455.c368216055@nixpkgs.nixlore.dev>
In-Reply-To: <35455@nixpkgs.nixlore.dev>
References: <35455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35455#issuecomment-368216055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35455&attempt_id=46a9e20b-0a94-41ea-b371-6afe46beb417)

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80/share/man/man3 to /nix/store/8rawyy8ca5rff5prc1ib093ga8pwqvrx-perl-Image-ExifTool-10.80-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80/share/man': Directory not empty
gzipping man pages under /nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80/lib  /nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80/bin
patching script interpreter paths in /nix/store/nqijwkbqp6irdbhgglj0k11za93scq7s-perl-Image-ExifTool-10.80
gzipping man pages under /nix/store/8rawyy8ca5rff5prc1ib093ga8pwqvrx-perl-Image-ExifTool-10.80-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8rawyy8ca5rff5prc1ib093ga8pwqvrx-perl-Image-ExifTool-10.80-devdoc
```
