From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180614 -> 20180623
Date: Thu, 05 Jul 2018 00:44:24 +0000
Message-ID: <43054.c402577096@nixpkgs.nixlore.dev>
In-Reply-To: <43054@nixpkgs.nixlore.dev>
References: <43054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43054#issuecomment-402577096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43054&attempt_id=ccb08b80-9884-4e3c-8e7d-90437ea196dc)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623/bin
patching script interpreter paths in /nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623
/nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623...
/nix/store/gzvzx410gmfz8m4ssx49z7jkbs1a6frp-chirp-daily-20180623
```
