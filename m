From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libfm-qt: 0.12.0 -> 0.13.1
Date: Sun, 24 Jun 2018 06:12:47 +0000
Message-ID: <42495.c399732283@nixpkgs.nixlore.dev>
In-Reply-To: <42495@nixpkgs.nixlore.dev>
References: <42495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42495#issuecomment-399732283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42495&attempt_id=5771f6db-9fbe-44bd-bce0-81adc91170d9)

Attempted: lxqt.libfm-qt

Partial log (click to expand)
```
  Add the installation prefix of "Qt5X11Extras" to CMAKE_PREFIX_PATH or set
  "Qt5X11Extras_DIR" to a directory containing one of the above files.  If
  "Qt5X11Extras" provides a separate development package or SDK, be sure it
  has been installed.


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-libfm-qt-0.13.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/hz28k0dsrv85gp5znidyv4bvkpa1hnkl-libfm-qt-0.13.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/hz28k0dsrv85gp5znidyv4bvkpa1hnkl-libfm-qt-0.13.1.drv' failed
```
