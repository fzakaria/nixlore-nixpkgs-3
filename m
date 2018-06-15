From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 10:57:41 +0000
Message-ID: <42065.c397586742@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397586742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=bdcc23a2-43a7-4007-89d4-25abcc3b9532)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
/nix/store/c31hd5m0i1hkyml99qh50p7f1p2wwyfb-nix-2.0.4-dev/include/nix/util.hh:23:9: warning: 'DT_DIR' macro redefined [-Wmacro-redefined]
#define DT_DIR 3
        ^
/nix/store/0yvai96flnxvsl8bn95nwcz1y7pd7xa5-Libsystem-osx-10.11.6/include/sys/dirent.h:126:9: note: previous definition is here
#define DT_DIR           4
        ^
3 warnings generated.
ninja: build stopped: subcommand failed.
builder for '/nix/store/d464qngb1ybqjfz1sblsm7r6q1lp5f6w-pythonix-0.1.1.drv' failed with exit code 1
error: build of '/nix/store/d464qngb1ybqjfz1sblsm7r6q1lp5f6w-pythonix-0.1.1.drv' failed
```
