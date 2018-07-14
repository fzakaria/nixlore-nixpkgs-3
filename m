From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: fix darwin build
Date: Sat, 14 Jul 2018 19:45:30 +0000
Message-ID: <43526.c405045558@nixpkgs.nixlore.dev>
In-Reply-To: <43526@nixpkgs.nixlore.dev>
References: <43526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43526#issuecomment-405045558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43526&attempt_id=062e837f-d097-44fb-ba78-3c261a7b89da)

Attempted: z3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g7vjpc043wswcykwy0lcg5y7fhcfxmsv-z3-4.7.1-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g7vjpc043wswcykwy0lcg5y7fhcfxmsv-z3-4.7.1-dev
checking for references to /build in /nix/store/g7vjpc043wswcykwy0lcg5y7fhcfxmsv-z3-4.7.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/r433s3v17k2szcq52hfdhaqpffpqi3pc-z3-4.7.1-python
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r433s3v17k2szcq52hfdhaqpffpqi3pc-z3-4.7.1-python/lib
patching script interpreter paths in /nix/store/r433s3v17k2szcq52hfdhaqpffpqi3pc-z3-4.7.1-python
checking for references to /build in /nix/store/r433s3v17k2szcq52hfdhaqpffpqi3pc-z3-4.7.1-python...
/nix/store/vidw2xi682zj9y2qqpp8jhn5m5zi6797-z3-4.7.1
```
