From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.1 -> 0.4.2
Date: Fri, 25 May 2018 11:46:28 +0000
Message-ID: <41077.c392028486@nixpkgs.nixlore.dev>
In-Reply-To: <41077@nixpkgs.nixlore.dev>
References: <41077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41077#issuecomment-392028486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41077&attempt_id=462f3d3f-d654-4a21-a5ae-7e48aad6311d)

Attempted: nheko

Partial log (click to expand)
```
[ 69%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_JoinRoom.cpp.o
[ 69%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_MemberList.cpp.o
[ 70%] Building CXX object CMakeFiles/nheko.dir/include/dialogs/moc_LeaveRoom.cpp.o
20 errors generated.
make[2]: *** [CMakeFiles/nheko.dir/build.make:2023: CMakeFiles/nheko.dir/src/notifications/ManagerMac.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/nheko.dir/all] Error 2
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/ynqlkssgxlkz92r70s6dsgbz944r35dx-nheko-0.4.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ynqlkssgxlkz92r70s6dsgbz944r35dx-nheko-0.4.2.drv' failed
```
