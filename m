From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some downloads in release-18.03 branch
Date: Fri, 30 Mar 2018 07:19:04 +0000
Message-ID: <38113.c377464306@nixpkgs.nixlore.dev>
In-Reply-To: <38113@nixpkgs.nixlore.dev>
References: <38113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38113#issuecomment-377464306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38113&attempt_id=b65b851d-a665-4105-ba0e-0b0c02da903f)

Attempted: cups

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1sds79vpd7m16akjz757mbppq625wkf0-cups-2.2.6-dev/bin
patching script interpreter paths in /nix/store/1sds79vpd7m16akjz757mbppq625wkf0-cups-2.2.6-dev
/nix/store/1sds79vpd7m16akjz757mbppq625wkf0-cups-2.2.6-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cups-2.2.6.drv-0 in /nix/store/1sds79vpd7m16akjz757mbppq625wkf0-cups-2.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cypdkp0hj039zmdnpzfraw54w4qhfclk-cups-2.2.6-man
gzipping man pages under /nix/store/cypdkp0hj039zmdnpzfraw54w4qhfclk-cups-2.2.6-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cypdkp0hj039zmdnpzfraw54w4qhfclk-cups-2.2.6-man
checking for references to /tmp/nix-build-cups-2.2.6.drv-0 in /nix/store/cypdkp0hj039zmdnpzfraw54w4qhfclk-cups-2.2.6-man...
/nix/store/rlwf2qkpgn9n2yixdg6c4dgxdpr0imgl-cups-2.2.6
```
