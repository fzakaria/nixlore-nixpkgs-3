From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-dev: 1.13.13 -> 1.14.0
Date: Mon, 30 Apr 2018 17:09:35 +0000
Message-ID: <39728.c385464029@nixpkgs.nixlore.dev>
In-Reply-To: <39728@nixpkgs.nixlore.dev>
References: <39728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39728#issuecomment-385464029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39728&attempt_id=242cda9e-801a-43d0-9eb0-1364c2299667)

Attempted: wesnoth-dev

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0
shrinking /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0/bin/wesnoth
shrinking /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0/bin/wesnothd
gzipping man pages under /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0/bin
patching script interpreter paths in /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0
/nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0...
/nix/store/kk2lcjayzj584gczvzmqbna8gc59g92j-wesnoth-1.14.0
```
