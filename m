From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 03:23:45 +0000
Message-ID: <46753.c426136402@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-426136402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=a9591bda-8913-4300-90eb-04c55bda93d4)

Attempted: openspin

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-openspin-unstable-2018-10-02.drv-0/source/PropellerCompiler'
clang++ -Wall -g -Wno-self-assign -o build/openspin.o -c SpinSource/openspin.cpp
clang++ -Wall -g -Wno-self-assign -o build/pathentry.o -c SpinSource/pathentry.cpp
clang++ -o ./build/openspin -Wall -g -Wno-self-assign ./build/openspin.o ./build/pathentry.o ./build/PropellerCompiler/libopenspin.a
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg5agp4a13ws3p2dd4bc1n0w4w3bb756-openspin-unstable-2018-10-02/bin
patching script interpreter paths in /nix/store/gg5agp4a13ws3p2dd4bc1n0w4w3bb756-openspin-unstable-2018-10-02
/nix/store/gg5agp4a13ws3p2dd4bc1n0w4w3bb756-openspin-unstable-2018-10-02
```
