From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: port to qt5
Date: Fri, 04 May 2018 15:36:06 +0000
Message-ID: <39974.c386639557@nixpkgs.nixlore.dev>
In-Reply-To: <39974@nixpkgs.nixlore.dev>
References: <39974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39974#issuecomment-386639557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39974&attempt_id=1f75d7d8-b228-415b-8d60-038949ff3250)

Attempted: simplescreenrecorder

Partial log (click to expand)
```
../glinject/elfhacks.h:67:3: error: #error neither __elf32 nor __elf64 is defined
 # error neither __elf32 nor __elf64 is defined
   ^~~~~
[3/55] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/GLInject.cpp.o
[4/55] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/GLXFrameGrabber.cpp.o
[5/55] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/SSRVideoStreamWriter.cpp.o
[6/55] Automatic MOC for target simplescreenrecorder
ninja: build stopped: subcommand failed.
builder for '/nix/store/92ipkhyaa5wyjqxpjdfkxykh89xs01ak-simplescreenrecorder-0.3.10.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/92ipkhyaa5wyjqxpjdfkxykh89xs01ak-simplescreenrecorder-0.3.10.drv' failed
```
