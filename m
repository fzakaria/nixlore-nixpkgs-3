From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 10:09:39 +0000
Message-ID: <41352.c393836606@nixpkgs.nixlore.dev>
In-Reply-To: <41352@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#issuecomment-393836606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41352&attempt_id=e6224730-fdc7-4720-8192-48bbf45cbcfc)

Attempted: dep2nix

Partial log (click to expand)
```
shrinking /nix/store/zdhh865w86q0wandqvcyz6pn9ambdhj0-dep2nix-0.0.1-bin/bin/dep2nix
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdhh865w86q0wandqvcyz6pn9ambdhj0-dep2nix-0.0.1-bin/bin
patching script interpreter paths in /nix/store/zdhh865w86q0wandqvcyz6pn9ambdhj0-dep2nix-0.0.1-bin
checking for references to /build in /nix/store/zdhh865w86q0wandqvcyz6pn9ambdhj0-dep2nix-0.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/fz2j6cq4v8fbbnzxp8haxmgf6gy0mrpb-dep2nix-0.0.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fz2j6cq4v8fbbnzxp8haxmgf6gy0mrpb-dep2nix-0.0.1
checking for references to /build in /nix/store/fz2j6cq4v8fbbnzxp8haxmgf6gy0mrpb-dep2nix-0.0.1...
/nix/store/zdhh865w86q0wandqvcyz6pn9ambdhj0-dep2nix-0.0.1-bin
```
