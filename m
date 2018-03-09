From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Fri, 09 Mar 2018 17:30:54 +0000
Message-ID: <36487.c371883455@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371883455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=1aca1fb9-81c1-48ce-b649-f3b4f4ec2158)

Partial log (click to expand)
```
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcrqpvnzxsi4k4vza9v03gafr4xgw2w7-cairo-1.14.12-dev/lib  /nix/store/vcrqpvnzxsi4k4vza9v03gafr4xgw2w7-cairo-1.14.12-dev/bin
patching script interpreter paths in /nix/store/vcrqpvnzxsi4k4vza9v03gafr4xgw2w7-cairo-1.14.12-dev
/nix/store/vcrqpvnzxsi4k4vza9v03gafr4xgw2w7-cairo-1.14.12-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/7vliclns8hdpwshb0m2rhg2njhn75a5v-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vcrqpvnzxsi4k4vza9v03gafr4xgw2w7-cairo-1.14.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/06gj7f4c7sff01andlrk9si13ih9qgr8-cairo-1.14.12-devdoc
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/06gj7f4c7sff01andlrk9si13ih9qgr8-cairo-1.14.12-devdoc
checking for references to /build in /nix/store/06gj7f4c7sff01andlrk9si13ih9qgr8-cairo-1.14.12-devdoc...
/nix/store/a8j97bp8pjymprz59jqr2yblvsy5wxg2-cairo-1.14.12
```
