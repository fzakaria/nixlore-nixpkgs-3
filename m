From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cb2bib: 1.9.7 -> 1.9.8
Date: Sat, 25 Aug 2018 01:08:44 +0000
Message-ID: <45616.c415918742@nixpkgs.nixlore.dev>
In-Reply-To: <45616@nixpkgs.nixlore.dev>
References: <45616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45616#issuecomment-415918742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45616&attempt_id=62e52a3d-7fad-42b7-b3e0-ae3c796c5d23)

Attempted: cb2bib

Partial log (click to expand)
```
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/wh660ivi6vyl21bnp8lln4wlnx0iidgr-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/1cgi14g8r2j1qfwj4940by4gbsa2ck4h-cb2bib-1.9.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1cgi14g8r2j1qfwj4940by4gbsa2ck4h-cb2bib-1.9.8.drv' failed
```
