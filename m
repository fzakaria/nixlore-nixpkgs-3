From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 20:36:56 +0000
Message-ID: <46056.c418509357@nixpkgs.nixlore.dev>
In-Reply-To: <46056@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#issuecomment-418509357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46056&attempt_id=2580d80b-5b32-485a-8865-c4acee345ca5)

Attempted: binutils

Partial log (click to expand)
```
building '/nix/store/4hsd39w3phx0n3vv35kxkkdavbhv84a2-binutils-wrapper-2.30.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/q1yv172qmsc9vlc8lcla4hpyamb2m00s-binutils-wrapper-2.30
Using dynamic linker: '/usr/lib/dyld'
/nix/store/q1yv172qmsc9vlc8lcla4hpyamb2m00s-binutils-wrapper-2.30
```
