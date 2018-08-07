From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 16:50:55 +0000
Message-ID: <44616.c411125566@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411125566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=00099814-b907-4d58-848b-ef4d2ea37b92)

Attempted: caffe

Partial log (click to expand)
```
[ 94%] Building CXX object modules/sfm/src/libmv/libmv/multiview/CMakeFiles/multiview.dir/twoviewtriangulation.cc.o
[ 94%] Linking CXX static library ../../../../../../lib/libmultiview.a
[ 94%] Built target multiview
Scanning dependencies of target correspondence
[ 94%] Building CXX object modules/sfm/src/libmv/libmv/correspondence/CMakeFiles/correspondence.dir/feature_matching.cc.o
[ 94%] Building CXX object modules/sfm/src/libmv/libmv/correspondence/CMakeFiles/correspondence.dir/matches.cc.o
[ 94%] Building CXX object modules/sfm/src/libmv/libmv/correspondence/CMakeFiles/correspondence.dir/nRobustViewMatching.cc.o
building of '/nix/store/dlcg8knb5g3lc9hsiwcnbjrld2wlmih6-opencv-3.4.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4ch8xcknhbmvvqp3fyx4wlgwwayq5ckv-caffe-1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4ch8xcknhbmvvqp3fyx4wlgwwayq5ckv-caffe-1.0.drv' failed
```
