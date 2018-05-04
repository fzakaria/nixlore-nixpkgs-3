From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: {upgrade,drop} GStreamer 0.10 dependency
Date: Fri, 04 May 2018 22:17:11 +0000
Message-ID: <39985.c386749156@nixpkgs.nixlore.dev>
In-Reply-To: <39985@nixpkgs.nixlore.dev>
References: <39985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39985#issuecomment-386749156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39985&attempt_id=bd02ba07-dc1b-4d8a-b3e7-a51d19faa38b)

Attempted: libcanberra, opencv, qstopmotion

Partial log (click to expand)
```
[72/79] Building CXX object CMakeFiles/qstopmotion.dir/src/domain/animation/projectserializer.cpp.o
[73/79] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/preferences/transformwidget.cpp.o
[74/79] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/preferences/generalwidget.cpp.o
[75/79] Building CXX object CMakeFiles/qstopmotion.dir/src/domain/animation/scene.cpp.o
[76/79] Building CXX object CMakeFiles/qstopmotion.dir/src/frontends/qtfrontend/qtfrontend.cpp.o
[77/79] Building CXX object CMakeFiles/qstopmotion.dir/src/domain/animation/animationproject.cpp.o
[78/79] Building CXX object CMakeFiles/qstopmotion.dir/qstopmotion_autogen/mocs_compilation.cpp.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/09zga2gisdjnmf0gms262kjg5480ib16-qstopmotion-2.3.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/09zga2gisdjnmf0gms262kjg5480ib16-qstopmotion-2.3.2.drv' failed
```
