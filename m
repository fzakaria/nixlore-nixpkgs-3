From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.423 -> 1.1.442
Date: Wed, 18 Apr 2018 11:24:02 +0000
Message-ID: <39089.c382354126@nixpkgs.nixlore.dev>
In-Reply-To: <39089@nixpkgs.nixlore.dev>
References: <39089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39089#issuecomment-382354126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39089&attempt_id=8de6507e-3912-4422-9708-11a3278342d9)

Attempted: rstudio

Partial log (click to expand)
```
[ 71%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionAskPass.cpp.o
[ 72%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionAsyncPackageInformation.cpp.o
[ 72%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionAuthoring.cpp.o
[ 72%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionBreakpoints.cpp.o
[ 72%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionCodeSearch.cpp.o
[ 72%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionUserCommands.cpp.o
[ 73%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionConsole.cpp.o
[ 73%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionDependencies.cpp.o
building of '/nix/store/0vjj2wfxyka2zjvw4gdm59ffhgkb5c52-RStudio-1.1.442.drv' timed out after 3600 seconds
error: build of '/nix/store/0vjj2wfxyka2zjvw4gdm59ffhgkb5c52-RStudio-1.1.442.drv' failed
```
