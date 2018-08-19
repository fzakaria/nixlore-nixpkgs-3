From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-jqr: fix build
Date: Sun, 19 Aug 2018 22:07:59 +0000
Message-ID: <45333.c414159416@nixpkgs.nixlore.dev>
In-Reply-To: <45333@nixpkgs.nixlore.dev>
References: <45333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45333#issuecomment-414159416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45333&attempt_id=a60c9f4c-abef-4e46-99a9-17dc9c3faf8a)

Attempted: rPackages.jqr

Partial log (click to expand)
```
** installing vignettes
** testing if installed package can be loaded
* DONE (jqr)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qmqbmyxj8yah93z4n8asvwm6h2ix7gp6-r-jqr-1.0.0
shrinking /nix/store/qmqbmyxj8yah93z4n8asvwm6h2ix7gp6-r-jqr-1.0.0/library/jqr/libs/jqr.so
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qmqbmyxj8yah93z4n8asvwm6h2ix7gp6-r-jqr-1.0.0
checking for references to /build in /nix/store/qmqbmyxj8yah93z4n8asvwm6h2ix7gp6-r-jqr-1.0.0...
/nix/store/qmqbmyxj8yah93z4n8asvwm6h2ix7gp6-r-jqr-1.0.0
```
