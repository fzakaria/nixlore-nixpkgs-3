From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Modify ceph package so that it compiles and runs fine on nixos
Date: Sun, 25 Feb 2018 20:54:00 +0000
Message-ID: <35479.c368343625@nixpkgs.nixlore.dev>
In-Reply-To: <35479@nixpkgs.nixlore.dev>
References: <35479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35479#issuecomment-368343625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35479&attempt_id=3d723dca-a2ad-4dbc-aea9-1ef7aa18ca49)

Partial log (click to expand)
```
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_auth.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_auth_keystone.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_auth_s3.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_basic_types.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_bucket.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_cache.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_client_io.cc.o
[ 30%] Building CXX object src/rgw/CMakeFiles/rgw_a.dir/rgw_common.cc.o
building of ‘/nix/store/40vy9ms9pii00p7vgxs546pz625c1085-ceph-12.2.2.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/40vy9ms9pii00p7vgxs546pz625c1085-ceph-12.2.2.drv’ failed
```
