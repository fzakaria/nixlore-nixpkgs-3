From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.12 -> 5.2.14
Date: Tue, 17 Jul 2018 14:04:41 +0000
Message-ID: <43659.c405593616@nixpkgs.nixlore.dev>
In-Reply-To: <43659@nixpkgs.nixlore.dev>
References: <43659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43659#issuecomment-405593616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43659&attempt_id=dd4ef98e-9c5f-43fb-b9b7-c766b3aefe35)

Attempted: virtualbox

Partial log (click to expand)
```
kBuild: Compiling VBox-xpcom-components - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/components/xcDll.cpp
kBuild: Compiling VBox-xpcom-components - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/components/nsStaticComponentLoader.cpp
kBuild: Linking VBox-xpcom-components
kBuild: Compiling VBox-xpcom-threads - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/threads/plevent.c
kBuild: Compiling VBox-xpcom-threads - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/threads/nsAutoLock.cpp
kBuild: Compiling VBox-xpcom-threads - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/threads/nsEnvironment.cpp
kBuild: Compiling VBox-xpcom-threads - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/threads/nsEventQueue.cpp
kBuild: Compiling VBox-xpcom-threads - /build/VirtualBox-5.2.14/src/libs/xpcom18a4/xpcom/threads/nsEventQueueService.cpp
building of '/nix/store/2lqdbbdvrvr6kklzz592lkjv43d7zzlm-virtualbox-5.2.14.drv' timed out after 3600 seconds
error: build of '/nix/store/2lqdbbdvrvr6kklzz592lkjv43d7zzlm-virtualbox-5.2.14.drv' failed
```
