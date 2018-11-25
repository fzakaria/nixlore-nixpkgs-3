From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Keybase software
Date: Sun, 25 Nov 2018 03:15:03 +0000
Message-ID: <51008.c441412141@nixpkgs.nixlore.dev>
In-Reply-To: <51008@nixpkgs.nixlore.dev>
References: <51008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51008#issuecomment-441412141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51008&attempt_id=cae4d61e-41d7-4ed9-b96e-de1c3e03e24a)

Attempted: kbfs, keybase, keybase-gui

Partial log (click to expand)
```
/nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0/share/keybase/Keybase
setting RPATH to: /nix/store/59mnmymn74qg44nhdjsfg5h210nc3lcj-systemd-239-lib/lib
searching for dependencies of /nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0/share/keybase/libnode.so
searching for dependencies of /nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0/share/keybase/libffmpeg.so
/nix/store/6vvwpp36gg1wd4g8zal990bsp0bnl142-kbfs-2.10.1-bin
/nix/store/84nv1cxl28y67gc5g0kpysjpcadpwvkp-keybase-2.10.1-bin
/nix/store/3mx0az81myx2y5k18hbl4y2j4kb93x8w-keybase-gui-2.11.0
```
