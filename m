From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlformat: init at 1.04
Date: Tue, 01 May 2018 01:02:54 +0000
Message-ID: <39785.c385573491@nixpkgs.nixlore.dev>
In-Reply-To: <39785@nixpkgs.nixlore.dev>
References: <39785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39785#issuecomment-385573491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39785&attempt_id=ea6e6694-fd2c-4ae8-82d4-703d87ceb6ca)

Attempted: xmlformat

Partial log (click to expand)
```
patching script interpreter paths in ./xmlformat.pl
./xmlformat.pl: interpreter directive changed from " /usr/bin/perl -w " to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl -w"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ls9wqrfpknjd3n4w3pcn0ginvbbckams-xmlformat-1.04
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ls9wqrfpknjd3n4w3pcn0ginvbbckams-xmlformat-1.04/bin
patching script interpreter paths in /nix/store/ls9wqrfpknjd3n4w3pcn0ginvbbckams-xmlformat-1.04
checking for references to /build in /nix/store/ls9wqrfpknjd3n4w3pcn0ginvbbckams-xmlformat-1.04...
/nix/store/ls9wqrfpknjd3n4w3pcn0ginvbbckams-xmlformat-1.04
```
