From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qboot: 20150603 -> 20170330, fix build
Date: Tue, 25 Sep 2018 20:28:47 +0000
Message-ID: <47364.c424489958@nixpkgs.nixlore.dev>
In-Reply-To: <47364@nixpkgs.nixlore.dev>
References: <47364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47364#issuecomment-424489958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47364&attempt_id=4780e977-4ca2-4857-a34d-4d7f6a717fbc)

Attempted: qboot

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0cibgwfva6x0dhxs86fjx6fy7l686kvl-qboot-20170330
shrinking /nix/store/0cibgwfva6x0dhxs86fjx6fy7l686kvl-qboot-20170330/bios.bin.elf
cannot find section .dynamic
strip is /nix/store/12dfjp75wyikscm4p3vlnn74ai8n5fcf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0cibgwfva6x0dhxs86fjx6fy7l686kvl-qboot-20170330
checking for references to /build in /nix/store/0cibgwfva6x0dhxs86fjx6fy7l686kvl-qboot-20170330...
cannot find section .dynamic
/nix/store/0cibgwfva6x0dhxs86fjx6fy7l686kvl-qboot-20170330
```
