From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlformat: init at 1.04
Date: Tue, 01 May 2018 01:03:22 +0000
Message-ID: <39785.c385573524@nixpkgs.nixlore.dev>
In-Reply-To: <39785@nixpkgs.nixlore.dev>
References: <39785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39785#issuecomment-385573524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39785&attempt_id=a5d3194e-414d-4e4e-9328-cd2885607585)

Attempted: xmlformat

Partial log (click to expand)
```
no configure script, doing nothing
building
patching script interpreter paths in ./xmlformat.pl
./xmlformat.pl: interpreter directive changed from " /usr/bin/perl -w " to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vz187sxxv6ha9j1gy95f90kczz3yiwc-xmlformat-1.04/bin
patching script interpreter paths in /nix/store/5vz187sxxv6ha9j1gy95f90kczz3yiwc-xmlformat-1.04
/nix/store/5vz187sxxv6ha9j1gy95f90kczz3yiwc-xmlformat-1.04
```
