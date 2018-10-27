From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.23 -> 5.7.24
Date: Sat, 27 Oct 2018 08:24:55 +0000
Message-ID: <49221.c433601835@nixpkgs.nixlore.dev>
In-Reply-To: <49221@nixpkgs.nixlore.dev>
References: <49221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49221#issuecomment-433601835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49221&attempt_id=1c3df1af-7c23-4ba3-90c2-a2c98f6a39d8)

Attempted: mysql57

Partial log (click to expand)
```
                 from /build/mysql-5.7.24/sql/item_geofunc_buffer.cc:24:
/nix/store/6qmfmricr58bjivgr16y9sjisakdykag-gcc-7.3.0/include/c++/7.3.0/bits/unique_ptr.h:51:28: note: declared here
   template<typename> class auto_ptr;
                            ^~~~~~~~
[ 73%] Building CXX object sql/CMakeFiles/sql.dir/item_geofunc_internal.cc.o
[ 73%] Building CXX object sql/CMakeFiles/sql.dir/item_geofunc_relchecks.cc.o
[ 73%] Building CXX object sql/CMakeFiles/sql.dir/item_geofunc_relchecks_bgwrap.cc.o
[ 73%] Building CXX object sql/CMakeFiles/sql.dir/item_geofunc_setops.cc.o
building of '/nix/store/vb1bnbj2zyk13y1yvhgy1m0mbap9bw5n-mysql-5.7.24.drv' timed out after 3600 seconds
error: build of '/nix/store/vb1bnbj2zyk13y1yvhgy1m0mbap9bw5n-mysql-5.7.24.drv' failed
```
