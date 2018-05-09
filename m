From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_librsvg:_2.42.3_=E2=86=92_2.42.4?=
Date: Wed, 09 May 2018 04:31:27 +0000
Message-ID: <40197.c387616890@nixpkgs.nixlore.dev>
In-Reply-To: <40197@nixpkgs.nixlore.dev>
References: <40197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40197#issuecomment-387616890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40197&attempt_id=0c094171-8e03-4ef1-82cc-881359fb13bb)

Attempted: librsvg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q8l3415brp3bms7f1ljrzq7vxsxrrss7-vala-0.38.4/lib  /nix/store/q8l3415brp3bms7f1ljrzq7vxsxrrss7-vala-0.38.4/bin
patching script interpreter paths in /nix/store/q8l3415brp3bms7f1ljrzq7vxsxrrss7-vala-0.38.4
/nix/store/q8l3415brp3bms7f1ljrzq7vxsxrrss7-vala-0.38.4/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/6p33wkvaa9al68sc9vx18arwg9cnnmsk-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q8l3415brp3bms7f1ljrzq7vxsxrrss7-vala-0.38.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/h6x2pnfkh7xrkjlpcngcyzka9nr56d5m-vala-0.38.4-devdoc
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h6x2pnfkh7xrkjlpcngcyzka9nr56d5m-vala-0.38.4-devdoc
checking for references to /build in /nix/store/h6x2pnfkh7xrkjlpcngcyzka9nr56d5m-vala-0.38.4-devdoc...
cannot build derivation '/nix/store/rwvwxjw7l5birin5b1lw2kkdimrq4gjj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rwvwxjw7l5birin5b1lw2kkdimrq4gjj-librsvg-2.42.4.drv' failed
```
