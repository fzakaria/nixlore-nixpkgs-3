From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.1.1 -> 1.2.1
Date: Sat, 21 Jul 2018 19:51:50 +0000
Message-ID: <43916.c406819765@nixpkgs.nixlore.dev>
In-Reply-To: <43916@nixpkgs.nixlore.dev>
References: <43916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43916#issuecomment-406819765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43916&attempt_id=db4fbbc7-1e0c-4128-9162-4b32b56f13d6)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash PREFIX=/nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1 PKG_CONFIG=/nix/store/5r3lfq3qdwk96ahn2wcxh4pjs4qhih80-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1
shrinking /nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1/bin/pspg
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1/bin
patching script interpreter paths in /nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1
checking for references to /build in /nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1...
/nix/store/4a3fjx0z9zlk2nsgwqp60b4cypbqgv61-pspg-1.2.1
```
