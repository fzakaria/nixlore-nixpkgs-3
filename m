From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ly: init at 0.1.2
Date: Thu, 08 Nov 2018 22:17:16 +0000
Message-ID: <49943.c437176205@nixpkgs.nixlore.dev>
In-Reply-To: <49943@nixpkgs.nixlore.dev>
References: <49943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49943#issuecomment-437176205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49943&attempt_id=4fb8d8b8-055c-48e1-a64d-bea07cb68bcf)

Attempted: ly

Partial log (click to expand)
```
compiling bin/ly
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1
shrinking /nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1/bin/ly
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1/bin
patching script interpreter paths in /nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1
checking for references to /build in /nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1...
/nix/store/42d1dnp25s9bx6ycad04bdpq8p1y4ifp-ly-0.2.1
```
