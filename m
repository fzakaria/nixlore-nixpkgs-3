From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build, 12.2.2 -> 12.2.7
Date: Sun, 26 Aug 2018 12:23:17 +0000
Message-ID: <45645.c416035207@nixpkgs.nixlore.dev>
In-Reply-To: <45645@nixpkgs.nixlore.dev>
References: <45645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45645#issuecomment-416035207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45645&attempt_id=74d412e0-8486-4b4a-9230-dbc0897cebb3)

Attempted: ceph

Partial log (click to expand)
```
[ 37%] Building CXX object src/CMakeFiles/common-objs.dir/common/histogram.cc.o
[ 37%] Building CXX object src/mon/CMakeFiles/mon.dir/AuthMonitor.cc.o
[ 38%] Building CXX object src/CMakeFiles/common-objs.dir/osd/osd_types.cc.o
[ 38%] Building CXX object src/mon/CMakeFiles/mon.dir/Elector.cc.o
[ 38%] Building CXX object src/CMakeFiles/common-objs.dir/osd/OpRequest.cc.o
[ 38%] Building CXX object src/mon/CMakeFiles/mon.dir/HealthMonitor.cc.o
[ 38%] Building CXX object src/CMakeFiles/common-objs.dir/common/blkdev.cc.o
[ 38%] Building CXX object src/CMakeFiles/common-objs.dir/common/common_init.cc.o
building of '/nix/store/i0cir1mh7bmvddyqb39rlqhb68iw6gkj-ceph-12.2.7.drv' timed out after 1800 seconds
error: build of '/nix/store/i0cir1mh7bmvddyqb39rlqhb68iw6gkj-ceph-12.2.7.drv' failed
```
