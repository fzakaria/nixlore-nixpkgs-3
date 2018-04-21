From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Sat, 21 Apr 2018 20:13:12 +0000
Message-ID: <39109.c383326508@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109#issuecomment-383326508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39109&attempt_id=77ba2fc6-5dde-4a5e-ad4f-ac809ccb760c)

Attempted: root, haskellPackages.xxhash-ffi

Partial log (click to expand)
```
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TMakeProject.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TMapFile.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TMemFile.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TStreamerInfo.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TStreamerInfoActions.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TStreamerInfoReadBuffer.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TStreamerInfoWriteBuffer.cxx.o
[ 75%] Building CXX object io/io/CMakeFiles/RIOObjs.dir/src/TZIPFile.cxx.o
building of '/nix/store/0yals5ysnfj3zzvwicd58x482lii9q53-root-6.12.06.drv' timed out after 1800 seconds
error: build of '/nix/store/0yals5ysnfj3zzvwicd58x482lii9q53-root-6.12.06.drv' failed
```
