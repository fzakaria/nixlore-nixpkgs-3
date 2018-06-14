From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] webkitgtk: 2.20.2 -> 2.20.3
Date: Thu, 14 Jun 2018 19:17:50 +0000
Message-ID: <42030.c397408430@nixpkgs.nixlore.dev>
In-Reply-To: <42030@nixpkgs.nixlore.dev>
References: <42030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42030#issuecomment-397408430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42030&attempt_id=9184cf37-52ab-43e1-aed5-e76699d87c71)

Attempted: webkitgtk

Partial log (click to expand)
```
[1451/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkDataTask.cpp.o
[1452/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkDataTaskBlob.cpp.o
[1453/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkResourceLoadParameters.cpp.o
[1454/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkConnectionToWebProcess.cpp.o
[1455/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkSession.cpp.o
[1456/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkSocketStream.cpp.o
[1457/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkResourceLoader.cpp.o
[1458/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/cache/NetworkCacheSpeculativeLoad.cpp.o
building of '/nix/store/2091yvyn33rpd00xs3r1pidbr7sn1r3b-webkitgtk-2.20.3.drv' timed out after 1800 seconds
error: build of '/nix/store/2091yvyn33rpd00xs3r1pidbr7sn1r3b-webkitgtk-2.20.3.drv' failed
```
