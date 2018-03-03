From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: init at 51d275c
Date: Sat, 03 Mar 2018 16:43:03 +0000
Message-ID: <36255.c370161575@nixpkgs.nixlore.dev>
In-Reply-To: <36255@nixpkgs.nixlore.dev>
References: <36255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36255#issuecomment-370161575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36255&attempt_id=a983ca24-7465-4d71-b27b-77c7c55b41f3)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23
shrinking /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23/bin/rtl_433
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23/lib  /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23/bin
patching script interpreter paths in /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23
checking for references to /build in /nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23...
/nix/store/azlg9b2q6gqw9j8ympqjkpx6vi2i0p4g-rtl_433-2018-02-23
```
