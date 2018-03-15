From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: 0.3.9 -> 0.3.10
Date: Thu, 15 Mar 2018 15:00:12 +0000
Message-ID: <37115.c373406137@nixpkgs.nixlore.dev>
In-Reply-To: <37115@nixpkgs.nixlore.dev>
References: <37115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37115#issuecomment-373406137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37115&attempt_id=e47a2012-f322-41c0-8fbd-255751c4e365)

Attempted: simplescreenrecorder

Partial log (click to expand)
```
../glinject/elfhacks.h:67:3: error: #error neither __elf32 nor __elf64 is defined
 # error neither __elf32 nor __elf64 is defined
   ^~~~~
[24/76] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/GLInject.cpp.o
[25/76] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/GLXFrameGrabber.cpp.o
[26/76] Building CXX object glinject/CMakeFiles/ssr-glinject.dir/SSRVideoStreamWriter.cpp.o
[27/76] Automatic MOC for target simplescreenrecorder
ninja: build stopped: subcommand failed.
builder for '/nix/store/gcb05n9k0nhldikfrd6z0c4i6909s4qk-simplescreenrecorder-0.3.10.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/gcb05n9k0nhldikfrd6z0c4i6909s4qk-simplescreenrecorder-0.3.10.drv' failed
```
