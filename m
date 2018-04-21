From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Sat, 21 Apr 2018 20:44:52 +0000
Message-ID: <39109.c383328339@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109#issuecomment-383328339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39109&attempt_id=1f4ebe0b-d176-4373-b133-ef8fc9c32620)

Attempted: root

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.xxhash-ffi

Partial log (click to expand)
```
[ 76%] Building CXX object hist/hist/CMakeFiles/Hist.dir/src/TAxis.cxx.o
[ 76%] Building CXX object hist/hist/CMakeFiles/Hist.dir/src/TAxisModLab.cxx.o
[ 76%] Building CXX object hist/hist/CMakeFiles/Hist.dir/src/Haxis.cxx.o
[ 76%] Building CXX object hist/hist/CMakeFiles/Hist.dir/src/HFitInterface.cxx.o
[ 76%] Building CXX object tree/tree/CMakeFiles/Tree.dir/src/TSelectorScalar.cxx.o
[ 76%] Building CXX object tree/tree/CMakeFiles/Tree.dir/src/TSelectorList.cxx.o
[ 76%] Building CXX object tree/tree/CMakeFiles/Tree.dir/src/TSelector.cxx.o
[ 76%] Building CXX object tree/tree/CMakeFiles/Tree.dir/src/TQueryResult.cxx.o
building of '/nix/store/j9wnxz34iq55lksiyi07flr291kcs6gn-root-6.12.06.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/j9wnxz34iq55lksiyi07flr291kcs6gn-root-6.12.06.drv' failed
```
