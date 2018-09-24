From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape, libreoffice-still: fixup to avoid needing to use old poppler
Date: Mon, 24 Sep 2018 05:11:31 +0000
Message-ID: <47261.c423878275@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261#issuecomment-423878275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47261&attempt_id=922a8fa0-941a-411c-99b3-bfd669ad9a44)

Attempted: inkscape, libreoffice-still

Partial log (click to expand)
```
[ 53%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/tools/tool-base.cpp.o
[build CXX] vcl/source/window/btndlg.cxx
[build CXX] vcl/source/window/builder.cxx
[ 53%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/tools/tweak-tool.cpp.o
building of '/nix/store/6lgd6pzd6aaqbpbdj1zrkxjmxrvk9a5y-libreoffice-6.0.6.2.drv' timed out after 3600 seconds
[ 53%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/tools/zoom-tool.cpp.o
[ 53%] Building CXX object src/CMakeFiles/inkscape_base.dir/ui/dialog/aboutbox.cpp.o
building of '/nix/store/vvgi6cj8bnxkb6gpj3mb9cnd9im8krr7-inkscape-0.92.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/03kqj9m6nang82ml053wwcskjns45r7w-libreoffice-6.0.6.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/03kqj9m6nang82ml053wwcskjns45r7w-libreoffice-6.0.6.2.drv', '/nix/store/vvgi6cj8bnxkb6gpj3mb9cnd9im8krr7-inkscape-0.92.3.drv' failed
```
