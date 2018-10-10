From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: don't enable Objective-C{,++} on darwin
Date: Wed, 10 Oct 2018 23:22:15 +0000
Message-ID: <48184.c428765597@nixpkgs.nixlore.dev>
In-Reply-To: <48184@nixpkgs.nixlore.dev>
References: <48184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48184#issuecomment-428765597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48184&attempt_id=05f92ee2-ae18-4247-bc41-1b8a8f141d52)

Attempted: gfortran

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
'/nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0/bin/g77' -> 'gfortran'
'/nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0/bin/f77' -> 'gfortran'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0
patching script interpreter paths in /nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0
checking for references to /build in /nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0...
/nix/store/qisl6nxy6vgaxbb766hhrbq2y3as4xm9-gfortran-wrapper-7.3.0
```
