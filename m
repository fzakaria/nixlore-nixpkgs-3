From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.6 -> 3.7
Date: Fri, 08 Jun 2018 17:13:52 +0000
Message-ID: <41564.c395826983@nixpkgs.nixlore.dev>
In-Reply-To: <41564@nixpkgs.nixlore.dev>
References: <41564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41564#issuecomment-395826983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41564&attempt_id=f2952a62-25be-44d0-9145-75e101f98dba)

Attempted: xfstests

Partial log (click to expand)
```
shrinking /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/lib/xfstests/ltp/growfiles
shrinking /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/lib/xfstests/ltp/fsx
shrinking /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/lib/xfstests/ltp/fsstress
shrinking /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/lib/xfstests/ltp/doio
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/lib  /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/bin
patching script interpreter paths in /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11
/nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11/bin/xfstests-check: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11...
/nix/store/ramm2bpldcii3m5v6zgrvmzvdrdjgfx1-xfstests-2018-04-11
```
