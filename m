From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Fri, 16 Mar 2018 08:41:12 +0000
Message-ID: <37162.c373642345@nixpkgs.nixlore.dev>
In-Reply-To: <37162@nixpkgs.nixlore.dev>
References: <37162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37162#issuecomment-373642345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37162&attempt_id=0535c7cc-15a6-4c86-9f4b-8c89454679b6)

Attempted: atlas

Partial log (click to expand)
```
mv: cannot stat 'lib/Makefile': No such file or directory
../configure: line 482: can't create lib/Makefile: nonexistent directory
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/yq16vcdl95kfqjzq23lxhin38i3whlyj-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/dqz6xzhkk0cw5wl58y0g3lq72pbxc3ir-atlas-3.10.3.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/dqz6xzhkk0cw5wl58y0g3lq72pbxc3ir-atlas-3.10.3.drv' failed
```
