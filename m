From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 23:43:12 +0000
Message-ID: <50851.c440469158@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440469158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50851&attempt_id=03ece8b3-24fc-4b55-99d4-68558806ea62)

Attempted: mindforger

Partial log (click to expand)
```
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
make[2]: *** [Source/WebCore/CMakeFiles/WebCore.dir/build.make:12375: Source/WebCore/CMakeFiles/WebCore.dir/css/CSSAllInOne.cpp.o] Error 4
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:783: Source/WebCore/CMakeFiles/WebCore.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/q3q603mwkl7wfwfkfb18zpg1hd0bsyk3-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 2
cannot build derivation '/nix/store/imaa3s0g08asn074yrajz84bs4gwllhk-mindforger-1.48.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/imaa3s0g08asn074yrajz84bs4gwllhk-mindforger-1.48.2.drv' failed
```
