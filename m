From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.1.0 -> 2.2.0
Date: Sun, 20 May 2018 23:47:48 +0000
Message-ID: <40849.c390522108@nixpkgs.nixlore.dev>
In-Reply-To: <40849@nixpkgs.nixlore.dev>
References: <40849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40849#issuecomment-390522108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40849&attempt_id=eb0a7296-3682-4844-a179-6754150732a2)

Attempted: srtp

Partial log (click to expand)
```
/nix/store/gv6fp0sg59cmq1g7gkg4sl7jfc7kvgh1-coreutils-8.29/bin/install -c -d /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0
shrinking /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0/lib/libsrtp2.so.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0/lib
patching script interpreter paths in /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0
checking for references to /build in /nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0...
/nix/store/j8qx6ssbyifzj6w7cbwjn3vykj5acsfl-libsrtp-2.2.0
```
