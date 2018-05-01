From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luafilesystem: 1.6.3 -> 1.7.0
Date: Tue, 01 May 2018 21:09:18 +0000
Message-ID: <39711.c385791146@nixpkgs.nixlore.dev>
In-Reply-To: <39711@nixpkgs.nixlore.dev>
References: <39711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39711#issuecomment-385791146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39711&attempt_id=352876e6-b74d-49c9-807a-6b650e938637)

Attempted: prosody, luakit

The following builds were skipped because they don't evaluate on aarch64-linux: luaPackags.luafilesystem

Partial log (click to expand)
```
[1857/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebPageUpdatePreferences.cpp.o
[1858/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebConnectionMessageReceiver.cpp.o
[1859/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/ChildProcessMessageReceiver.cpp.o
[1860/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebURLSchemeTaskProxy.cpp.o
[1861/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Plugins/Netscape/NPRuntimeObjectMap.cpp.o
[1862/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/InjectedBundlePageUIClient.cpp.o
[1863/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/NetworkResourceLoaderMessageReceiver.cpp.o
building of '/nix/store/zshrs0cdjcwfbak49lcfw1cxpq458h6m-webkitgtk-2.20.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/alm0nkhf5zkg9y2m3ja1diz7qs7a6pb6-luakit-2017.08.10.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/alm0nkhf5zkg9y2m3ja1diz7qs7a6pb6-luakit-2017.08.10.drv' failed
```
