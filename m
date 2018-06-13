From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.webkitgtk: 2.20.2 -> 2.20.3
Date: Wed, 13 Jun 2018 23:01:09 +0000
Message-ID: <41937.c397114821@nixpkgs.nixlore.dev>
In-Reply-To: <41937@nixpkgs.nixlore.dev>
References: <41937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41937#issuecomment-397114821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41937&attempt_id=51ce2c4b-ede8-460a-b97f-984c6523455d)

Attempted: webkitgtk

Partial log (click to expand)
```
[1864/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/NPObjectMessageReceiverMessageReceiver.cpp.o
[1865/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebInspectorClient.cpp.o
[1866/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebProcessConnectionMessageReceiver.cpp.o
[1867/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/PluginControllerProxyMessageReceiver.cpp.o
[1868/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/StorageProcessMessageReceiver.cpp.o
[1869/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebEditorClient.cpp.o
[1870/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/CacheStorageEngineConnectionMessageReceiver.cpp.o
[1871/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebGeolocationManagerProxyMessageReceiver.cpp.o
building of '/nix/store/dv719jszj26gln8albm4bkksxbf3r8cm-webkitgtk-2.20.3.drv' timed out after 3600 seconds
error: build of '/nix/store/dv719jszj26gln8albm4bkksxbf3r8cm-webkitgtk-2.20.3.drv' failed
```
