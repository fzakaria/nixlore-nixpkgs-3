From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.0 -> 6.5.1
Date: Sun, 19 Aug 2018 22:28:11 +0000
Message-ID: <45258.c414160482@nixpkgs.nixlore.dev>
In-Reply-To: <45258@nixpkgs.nixlore.dev>
References: <45258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45258#issuecomment-414160482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45258&attempt_id=568063f1-efac-41e5-abc4-4b9b92ff9bba)

Attempted: yarp

Partial log (click to expand)
```
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_init.so.2.3.70.2
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_sig.so.2.3.70.2
shrinking /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib/libYARP_OS.so.2.3.70.2
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/lib  /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2/bin
patching script interpreter paths in /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2
checking for references to /build in /nix/store/3y47d6ha4f4h173myfcggpg0aiz22qmw-yarp-2.3.70.2...
```
