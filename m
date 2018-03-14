From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 0.92.2 -> 0.92.3
Date: Wed, 14 Mar 2018 21:31:40 +0000
Message-ID: <37018.c373181754@nixpkgs.nixlore.dev>
In-Reply-To: <37018@nixpkgs.nixlore.dev>
References: <37018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37018#issuecomment-373181754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37018&attempt_id=60f28817-99b3-4840-8f8a-64f68f25fd59)

Attempted: inkscape

Partial log (click to expand)
```
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/floating-behavior.cpp.o
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/font-substitution.cpp.o
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/glyphs.cpp.o
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/grid-arrange-tab.cpp.o
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/guides.cpp.o
[ 55%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/icon-preview.cpp.o
[ 56%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/inkscape-preferences.cpp.o
[ 56%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/input.cpp.o
building of '/nix/store/ls9ffjzzmn4vvnkjmf7bqi7278gy0m9s-inkscape-0.92.3.drv' timed out after 3600 seconds
error: build of '/nix/store/ls9ffjzzmn4vvnkjmf7bqi7278gy0m9s-inkscape-0.92.3.drv' failed
```
