From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradcpp: 0.4 -> 0.5.2
Date: Fri, 09 Mar 2018 23:11:31 +0000
Message-ID: <36705.c371971769@nixpkgs.nixlore.dev>
In-Reply-To: <36705@nixpkgs.nixlore.dev>
References: <36705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36705#issuecomment-371971769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36705&attempt_id=7c8655d6-1c67-4785-bc10-bc6546bf0810)

Partial log (click to expand)
```
install tradcpp /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2
shrinking /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2/bin/tradcpp
gzipping man pages under /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2/bin 
patching script interpreter paths in /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2
checking for references to /tmp/nix-build-tradcpp-0.5.2.drv-0 in /nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2...
/nix/store/s2kanna6c53sqm590xv8598j075j1ikb-tradcpp-0.5.2
```
