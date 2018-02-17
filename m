From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 9.2.0 -> 12.2.2
Date: Sat, 17 Feb 2018 11:47:21 +0000
Message-ID: <33894.c366436021@nixpkgs.nixlore.dev>
In-Reply-To: <33894@nixpkgs.nixlore.dev>
References: <33894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33894#issuecomment-366436021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33894&attempt_id=85a9ce4b-f06b-4400-9a36-fdb80cfe3335)

Partial log (click to expand)
```
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/Capability.cc.o
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/MDSDaemon.cc.o
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/MDSRank.cc.o
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/Beacon.cc.o
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/flock.cc.o
[ 25%] Building C object src/mds/CMakeFiles/mds.dir/locks.c.o
[ 25%] Building CXX object src/mds/CMakeFiles/mds.dir/journal.cc.o
building of ‘/nix/store/hyjyagxn8y7wwjgk20h1hsx4agh1v00b-ceph-12.2.2.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/78a2lv0pqwkx1gk2bz5z5ypak4jn50lv-bareos-15.2.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/78a2lv0pqwkx1gk2bz5z5ypak4jn50lv-bareos-15.2.4.drv’, ‘/nix/store/hyjyagxn8y7wwjgk20h1hsx4agh1v00b-ceph-12.2.2.drv’ failed
```
