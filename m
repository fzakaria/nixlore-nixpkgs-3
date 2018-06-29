From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.80 -> 11.01
Date: Fri, 29 Jun 2018 21:11:04 +0000
Message-ID: <42757.c401475080@nixpkgs.nixlore.dev>
In-Reply-To: <42757@nixpkgs.nixlore.dev>
References: <42757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42757#issuecomment-401475080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42757&attempt_id=f0afe056-4e85-416f-b08f-7cebf0a93a56)

Attempted: exiftool

Partial log (click to expand)
```
Moving /nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01/share/man/man3 to /nix/store/4iza3pqi0gbs0z8sr3h5z14lxf82n0nq-perl-Image-ExifTool-11.01-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01/share/man': Directory not empty
gzipping man pages under /nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01/lib  /nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01/bin
patching script interpreter paths in /nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01
gzipping man pages under /nix/store/4iza3pqi0gbs0z8sr3h5z14lxf82n0nq-perl-Image-ExifTool-11.01-devdoc/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4iza3pqi0gbs0z8sr3h5z14lxf82n0nq-perl-Image-ExifTool-11.01-devdoc
/nix/store/3hpqz7ikqzdqr5hklnmdmbcvniyhyg8x-perl-Image-ExifTool-11.01
```
