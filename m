From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.11 -> 3.12
Date: Sat, 10 Nov 2018 13:57:42 +0000
Message-ID: <50122.c437585670@nixpkgs.nixlore.dev>
In-Reply-To: <50122@nixpkgs.nixlore.dev>
References: <50122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50122#issuecomment-437585670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50122&attempt_id=32b2428f-6758-49e1-af87-f9d9d54014fd)

Attempted: xfstests

Partial log (click to expand)
```
shrinking /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/lib/xfstests/ltp/growfiles
shrinking /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/lib/xfstests/ltp/fsx
shrinking /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/lib/xfstests/ltp/fsstress
shrinking /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/lib/xfstests/ltp/doio
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/lib  /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/bin
patching script interpreter paths in /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11
/nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11/bin/xfstests-check: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11...
/nix/store/bxyha1kf7qwglvss7kj698s8bm3b8g96-xfstests-2018-04-11
```
