From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xca: 1.4.0 -> 1.4.1
Date: Thu, 15 Mar 2018 20:14:03 +0000
Message-ID: <37143.c373508175@nixpkgs.nixlore.dev>
In-Reply-To: <37143@nixpkgs.nixlore.dev>
References: <37143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37143#issuecomment-373508175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37143&attempt_id=f9c36c74-a7a0-44e4-a5e6-f063f5637395)

Attempted: xca

Partial log (click to expand)
```
config.status: creating local.h
building
build flags: -j8 -l8 SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
  GEN    commithash.h
  UIC    [ui] ui_About.h
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: /bin/uic: No such file or directory
make[1]: *** [/private/tmp/nix-build-xca-1.4.1.drv-0/xca-1.4.1/Rules.mak:25: ui_About.h] Error 127
make: *** [Makefile:73: do.ui] Error 2
builder for '/nix/store/a1zsx5gynkiqqi2msg1bpa9c6b8yyd0j-xca-1.4.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/a1zsx5gynkiqqi2msg1bpa9c6b8yyd0j-xca-1.4.1.drv' failed
```
