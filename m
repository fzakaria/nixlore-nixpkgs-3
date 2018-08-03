From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: use python3Packages
Date: Fri, 03 Aug 2018 14:15:52 +0000
Message-ID: <44403.c410267228@nixpkgs.nixlore.dev>
In-Reply-To: <44403@nixpkgs.nixlore.dev>
References: <44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44403#issuecomment-410267228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44403&attempt_id=904aeffa-0332-47f2-94a9-05d670cf39f1)

Attempted: bashplotlib

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11/lib  /nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11/bin
patching script interpreter paths in /nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11
checking for references to /build in /nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11...
wrapping `/nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11/bin/scatter'...
wrapping `/nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11/bin/hist'...
/nix/store/0vfshhblwmwd55mqlmzh064kna5fby7i-bashplotlib-2017-10-11
```
