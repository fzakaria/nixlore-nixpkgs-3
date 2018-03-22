From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Thu, 22 Mar 2018 15:48:15 +0000
Message-ID: <37628.c375355405@nixpkgs.nixlore.dev>
In-Reply-To: <37628@nixpkgs.nixlore.dev>
References: <37628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37628#issuecomment-375355405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37628&attempt_id=4af8b911-55fc-48b5-8496-1e0f75c3a0ec)

Attempted: fflas-ffpack

Partial log (click to expand)
```
../configure: line 540: can't create lib/Makefile: nonexistent directory
../configure: line 540: can't create lib/Makefile: nonexistent directory
../configure: line 540: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/yq16vcdl95kfqjzq23lxhin38i3whlyj-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/qgwvxbnpsjkjvbz08anjc10h5rcgp6b7-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/2iil7rngcgh5ln5h8rlnap0izh036frp-liblapack-3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vd8zds8h8hj152kl3iy7x6phvy6k4i8m-fflas-ffpack-2.3.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vd8zds8h8hj152kl3iy7x6phvy6k4i8m-fflas-ffpack-2.3.2.drv' failed
```
