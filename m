From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.0-rcgit.24 -> 1.2.30.1
Date: Sun, 17 Jun 2018 15:34:45 +0000
Message-ID: <42106.c397886837@nixpkgs.nixlore.dev>
In-Reply-To: <42106@nixpkgs.nixlore.dev>
References: <42106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42106#issuecomment-397886837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42106&attempt_id=895788ee-ad45-4b68-b91c-f51024ec1ef6)

Attempted: remmina

Partial log (click to expand)
```
[1764/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Plugins/Netscape/NetscapePluginNone.cpp.o
[1765/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Storage/ServiceWorkerClientFetch.cpp.o
[1766/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Storage/WebSWClientConnection.cpp.o
[1767/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Storage/WebServiceWorkerProvider.cpp.o
[1768/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Platform/IPC/StringReference.cpp.o
[1769/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/API/c/WKBundleScriptWorld.cpp.o
[1770/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Storage/WebServiceWorkerFetchTaskClient.cpp.o
building of '/nix/store/3h87065rc5zncavf6k95qizvp1snx69v-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qjxi7513g0rb36yb76532hp83dxgdx05-remmina-1.2.30.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qjxi7513g0rb36yb76532hp83dxgdx05-remmina-1.2.30.1.drv' failed
```
