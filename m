From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.6.3 -> 6.6.5
Date: Tue, 17 Apr 2018 12:29:25 +0000
Message-ID: <39064.c381974671@nixpkgs.nixlore.dev>
In-Reply-To: <39064@nixpkgs.nixlore.dev>
References: <39064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39064#issuecomment-381974671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39064&attempt_id=533d1793-db9c-416f-a814-68e5207f169d)

Attempted: frostwire-bin

Partial log (click to expand)
```
shrinking /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/share/java/libSystemUtilitiesX86.so
shrinking /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/share/java/libjlibtorrentX86.so
shrinking /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/share/java/libjlibtorrent.so
shrinking /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/share/java/libSystemUtilities.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/bin
patching script interpreter paths in /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5
/nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5...
/nix/store/6cgry9k7i6ni9a7axglsm5akmibryimi-frostwire-6.6.5
```
