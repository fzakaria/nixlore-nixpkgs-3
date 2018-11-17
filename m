From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Sat, 17 Nov 2018 21:14:11 +0000
Message-ID: <50382.c439648101@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-439648101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50382&attempt_id=55e89fad-f110-4c93-af1c-6eae168ec45c)

Attempted: python, spruned

Partial log (click to expand)
```
/build/spruned-0.0.4b4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4/lib  /nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4/bin
patching script interpreter paths in /nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4
checking for references to /build in /nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4...
wrapping `/nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4/bin/spruned'...
/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15
/nix/store/7wdz2lh5c751594wi002z1vlbjri5v4r-spruned-0.0.4b4
```
