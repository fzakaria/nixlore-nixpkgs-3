From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimNox: drop
Date: Mon, 06 Aug 2018 19:58:37 +0000
Message-ID: <44569.c410834228@nixpkgs.nixlore.dev>
In-Reply-To: <44569@nixpkgs.nixlore.dev>
References: <44569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44569#issuecomment-410834228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44569&attempt_id=4185c2c6-4445-44fa-8748-cbc7c7773001)

Attempted: ezquake

Partial log (click to expand)
```
./gl_warp_sin.h
./gl_warp.c
./gl_texture.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qpijl8fwbvvgjn5bgpmwsma0mjd0rc6s-ezquake-3.0.1
shrinking /nix/store/qpijl8fwbvvgjn5bgpmwsma0mjd0rc6s-ezquake-3.0.1/bin/ezquake
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpijl8fwbvvgjn5bgpmwsma0mjd0rc6s-ezquake-3.0.1/bin
patching script interpreter paths in /nix/store/qpijl8fwbvvgjn5bgpmwsma0mjd0rc6s-ezquake-3.0.1
checking for references to /build in /nix/store/qpijl8fwbvvgjn5bgpmwsma0mjd0rc6s-ezquake-3.0.1...
```
