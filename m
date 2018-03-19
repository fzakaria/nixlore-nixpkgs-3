From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.12.3 -> 1.14.2
Date: Mon, 19 Mar 2018 02:28:10 +0000
Message-ID: <37343.c374083427@nixpkgs.nixlore.dev>
In-Reply-To: <37343@nixpkgs.nixlore.dev>
References: <37343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37343#issuecomment-374083427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37343&attempt_id=2061b3fd-deab-42f7-9c88-e9d7f3900ab9)

Attempted: libv4l

Partial log (click to expand)
```
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fc8jylbkw5bfjr43ycpikbfhk4q3b4f-v4l-utils-1.14.2/lib
patching script interpreter paths in /nix/store/0fc8jylbkw5bfjr43ycpikbfhk4q3b4f-v4l-utils-1.14.2
checking for references to /build in /nix/store/0fc8jylbkw5bfjr43ycpikbfhk4q3b4f-v4l-utils-1.14.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/alghsaib566qi2317gcvfr3h6dxak0v3-v4l-utils-1.14.2-dev
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/alghsaib566qi2317gcvfr3h6dxak0v3-v4l-utils-1.14.2-dev/lib
patching script interpreter paths in /nix/store/alghsaib566qi2317gcvfr3h6dxak0v3-v4l-utils-1.14.2-dev
checking for references to /build in /nix/store/alghsaib566qi2317gcvfr3h6dxak0v3-v4l-utils-1.14.2-dev...
/nix/store/0fc8jylbkw5bfjr43ycpikbfhk4q3b4f-v4l-utils-1.14.2
```
