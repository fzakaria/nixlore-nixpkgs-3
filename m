From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.3.1 -> 3.5.0
Date: Sun, 17 Jun 2018 18:34:10 +0000
Message-ID: <42100.c397897527@nixpkgs.nixlore.dev>
In-Reply-To: <42100@nixpkgs.nixlore.dev>
References: <42100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42100#issuecomment-397897527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42100&attempt_id=e6a9ecc2-9f3d-4512-a798-888cf0298c44)

Attempted: copyq

Partial log (click to expand)
```
-- Found X11: /nix/store/56x9x8b9a2i3nbwd1i7q9bxx079ghpmf-libX11-1.6.5/lib/libX11.so
-- Building for X11 window system.
CMake Error at src/CMakeLists.txt:89 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/rvn8b6vipxc6dd6whwjw403vrj1nc08z-CopyQ-3.4.0.drv' failed with exit code 1
error: build of '/nix/store/rvn8b6vipxc6dd6whwjw403vrj1nc08z-CopyQ-3.4.0.drv' failed
```
