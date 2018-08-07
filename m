From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: 2.3.2 -> 2.4.0
Date: Tue, 07 Aug 2018 23:57:12 +0000
Message-ID: <44642.c411239691@nixpkgs.nixlore.dev>
In-Reply-To: <44642@nixpkgs.nixlore.dev>
References: <44642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44642#issuecomment-411239691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44642&attempt_id=9d25bb60-8ae1-4607-94d6-acd837ab72e2)

Attempted: qstopmotion

Partial log (click to expand)
```
[73/80] Building CXX object CMakeFiles/qstopmotion.dir/src/technical/grabber/imagegrabberfacade.cpp.o
[74/80] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/preferences/projectwidget.cpp.o
[75/80] Building CXX object CMakeFiles/qstopmotion.dir/src/technical/grabber/video4linux2/v4l2grabber.cpp.o
[76/80] Building CXX object CMakeFiles/qstopmotion.dir/src/domain/animation/animationproject.cpp.o
[77/80] Building CXX object CMakeFiles/qstopmotion.dir/src/domain/animation/scene.cpp.o
[78/80] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/dialogs/cameracontrollerdialog.cpp.o
[79/80] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/qtfrontend.cpp.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/h8jn3a3xjh6dfcwwrryd34fnhmmw6q58-qstopmotion-2.4.0.drv' failed with exit code 1
error: build of '/nix/store/h8jn3a3xjh6dfcwwrryd34fnhmmw6q58-qstopmotion-2.4.0.drv' failed
```
