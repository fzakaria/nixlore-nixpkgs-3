From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: 2.0.0 -> 3.0.0
Date: Fri, 06 Jul 2018 05:43:57 +0000
Message-ID: <42996.c402932131@nixpkgs.nixlore.dev>
In-Reply-To: <42996@nixpkgs.nixlore.dev>
References: <42996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42996#issuecomment-402932131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42996&attempt_id=bbf08ed5-6401-4f52-914a-42f9eff52adc)

Attempted: kodi

Partial log (click to expand)
```
Scanning dependencies of target messagingHelpers
[ 68%] Building CXX object build/messagingHelpers/CMakeFiles/messagingHelpers.dir/DialogHelper.cpp.o
[ 68%] Linking CXX static library messagingHelpers.a
[ 68%] Built target messagingHelpers
Scanning dependencies of target pictures
[ 68%] Building CXX object build/pictures/CMakeFiles/pictures.dir/GUIDialogPictureInfo.cpp.o
[ 68%] Building CXX object build/pictures/CMakeFiles/pictures.dir/GUIViewStatePictures.cpp.o
building of '/nix/store/zcyj4s2q4qg5fadkxz9kyrisyhlv6l2w-kodi-17.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6z40nsh9dmlp64zr2i4l1fs1qxn5p5a4-kodi-17.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6z40nsh9dmlp64zr2i4l1fs1qxn5p5a4-kodi-17.6.drv' failed
```
