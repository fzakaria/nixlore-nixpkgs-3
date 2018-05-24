From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.4.0 -> 0.4.1
Date: Thu, 24 May 2018 17:47:07 +0000
Message-ID: <41030.c391801728@nixpkgs.nixlore.dev>
In-Reply-To: <41030@nixpkgs.nixlore.dev>
References: <41030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41030#issuecomment-391801728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41030&attempt_id=e28fea3f-32a8-4729-a234-9ae51fa21caa)

Attempted: nheko

Partial log (click to expand)
```
[ 67%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_ImageOverlay.cpp.o
[ 68%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_PreviewUploadOverlay.cpp.o
[ 68%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_InviteUsers.cpp.o
20 errors generated.
make[2]: *** [CMakeFiles/nheko.dir/build.make:2023: CMakeFiles/nheko.dir/src/notifications/ManagerMac.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/nheko.dir/all] Error 2
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/8fdmxz2pjwxn2v5x1pkpkp773if87lay-nheko-0.4.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8fdmxz2pjwxn2v5x1pkpkp773if87lay-nheko-0.4.1.drv' failed
```
