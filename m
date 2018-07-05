From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] Get rid of 2 unneeded packages
Date: Thu, 05 Jul 2018 23:14:34 +0000
Message-ID: <43088.c402878687@nixpkgs.nixlore.dev>
In-Reply-To: <43088@nixpkgs.nixlore.dev>
References: <43088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43088#issuecomment-402878687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43088&attempt_id=4202afcf-4a59-491b-8349-a784d400777a)

Attempted: lessc, xxd

Partial log (click to expand)
```
cannot build derivation '/nix/store/x3v9haiwhq3l0qskll2kdnnvznpr6zdc-nodejs-6.14.3.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/dqjgndji7krblc0ybkjw5hn2x61vxvch-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/dq1bpip5znnc74k7dvr8m9in5408h1yl-node-less-3.0.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1z1mi4d2y9js3nilkyfzq0b681a6jdxm-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/lscd7a24n94bw1nh9s5i6lgadk15vzdv-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/x8vd5bqx9zb7kzihyvraxbiw62g700s3-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/srywqb015r9pqs6fa1hsl6qax4kmr046-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7kvx68dw97r5q9q6cx223pnv2633v4bl-vim-8.1.0146.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/b3kr8zdbwfh13ypbjc1plrb4r4kdqd26-xxd-1003.1-2008.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/b3kr8zdbwfh13ypbjc1plrb4r4kdqd26-xxd-1003.1-2008.drv', '/nix/store/dq1bpip5znnc74k7dvr8m9in5408h1yl-node-less-3.0.4.drv' failed
```
