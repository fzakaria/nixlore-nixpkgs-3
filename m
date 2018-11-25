From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Keybase software
Date: Sun, 25 Nov 2018 02:48:32 +0000
Message-ID: <51008.c441411134@nixpkgs.nixlore.dev>
In-Reply-To: <51008@nixpkgs.nixlore.dev>
References: <51008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51008#issuecomment-441411134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51008&attempt_id=96bd13bd-e0bc-4d23-92fa-e92dfa8e25c5)

Attempted: kbfs, keybase, keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin
shrinking /nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin/bin/keybase
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin/bin
patching script interpreter paths in /nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin
checking for references to /build in /nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/6vvwpp36gg1wd4g8zal990bsp0bnl142-kbfs-2.10.1-bin
/nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin
/nix/store/w9s860y5zjbnvp1zkbfm44x4mcr2mdxz-keybase-gui-2.11.0
```
