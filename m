From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.internetarchive: 1.7.2 -> 1.8.1
Date: Sun, 18 Nov 2018 01:33:53 +0000
Message-ID: <50538.c439660536@nixpkgs.nixlore.dev>
In-Reply-To: <50538@nixpkgs.nixlore.dev>
References: <50538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50538#issuecomment-439660536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50538&attempt_id=e0de67fb-2e01-443a-8742-fc4403584d34)

Attempted: python27Packages.internetarchive, python36Packages.internetarchive

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1/lib  /nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1/bin
patching script interpreter paths in /nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1
checking for references to /build in /nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1...
wrapping `/nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1/bin/ia'...
/nix/store/hn73ccgbafnlpki28chqxhnp6wcim5kc-python2.7-internetarchive-1.8.1
/nix/store/b6n2qs4h7rgs886zhw6hrlv21nb37c28-python3.6-internetarchive-1.8.1
```
