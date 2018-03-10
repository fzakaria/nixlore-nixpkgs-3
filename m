From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: fix build with gcc7
Date: Sat, 10 Mar 2018 22:47:25 +0000
Message-ID: <36766.c372073409@nixpkgs.nixlore.dev>
In-Reply-To: <36766@nixpkgs.nixlore.dev>
References: <36766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36766#issuecomment-372073409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36766&attempt_id=4bb837a8-f780-4fcf-b3cd-9e98e83d756e)

Partial log (click to expand)
```
moving /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/man to /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0
shrinking /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/sbin/fcgiwrap
gzipping man pages under /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/sbin
patching script interpreter paths in /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0
checking for references to /build in /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0...
moving /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/sbin/* to /nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0/bin
/nix/store/ijl9gjdbidjarp737z2f86xfxxrf0akn-fcgiwrap-1.1.0
```
