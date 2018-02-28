From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tulip: 4.9.0 -> 5.1.0
Date: Wed, 28 Feb 2018 18:52:54 +0000
Message-ID: <36071.c369343327@nixpkgs.nixlore.dev>
In-Reply-To: <36071@nixpkgs.nixlore.dev>
References: <36071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36071#issuecomment-369343327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36071&attempt_id=c408e2ce-0db6-4b74-ad3d-4231457837cc)

Partial log (click to expand)
```
Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/planarlayout/MMCBBase.cpp.o
Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/energybased/multilevelmixer/MMMExampleNiceLayout.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/variable.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/infeascon.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/conbranchrule.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/global.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/branchrule.cpp.o
[ 18%] Building CXX object thirdparty/OGDF/CMakeFiles/OGDF-tulip-5.1.dir/src/ogdf/abacus/conclass.cpp.o
building of '/nix/store/pgqxwb1bdqzq55r07g1ia3p6gwc121v2-tulip-5.1.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/pgqxwb1bdqzq55r07g1ia3p6gwc121v2-tulip-5.1.0.drv' failed
```
