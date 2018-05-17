From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Thu, 17 May 2018 12:27:49 +0000
Message-ID: <40470.c389848919@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389848919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=3aec168e-03bc-4a60-94d6-a65f5d17fa3e)

Attempted: libnl

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3gj71lgsh14wskxm0207a0i96fz2pnnw-libnl-3.4.0/lib
patching script interpreter paths in /nix/store/3gj71lgsh14wskxm0207a0i96fz2pnnw-libnl-3.4.0
checking for references to /build in /nix/store/3gj71lgsh14wskxm0207a0i96fz2pnnw-libnl-3.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ga635qzbypxlf4xi7knfajpvjrf35y9w-libnl-3.4.0-man
gzipping man pages under /nix/store/ga635qzbypxlf4xi7knfajpvjrf35y9w-libnl-3.4.0-man/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ga635qzbypxlf4xi7knfajpvjrf35y9w-libnl-3.4.0-man
checking for references to /build in /nix/store/ga635qzbypxlf4xi7knfajpvjrf35y9w-libnl-3.4.0-man...
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
/nix/store/xlqhggsvar0md4rp6m2nfjpgm0b2innr-libnl-3.4.0-bin
```
