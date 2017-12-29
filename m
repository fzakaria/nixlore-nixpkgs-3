From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Fri, 29 Dec 2017 22:57:15 +0000
Message-ID: <33060.r86017137@nixpkgs.nixlore.dev>
In-Reply-To: <33060@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#pullrequestreview-86017137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/j3yfhwcz55i0yb8g5bnp40py9dzy9rf5-cmake-3.9.6/share/cmake-3.9/Modules/FindPackageHandleStandardArgs.cmake:377 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/j3yfhwcz55i0yb8g5bnp40py9dzy9rf5-cmake-3.9.6/share/cmake-3.9/Modules/FindThreads.cmake:212 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:50 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-vimplugin-color_coded-2017-10-30.drv-0/color_coded-cb356b0/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-vimplugin-color_coded-2017-10-30.drv-0/color_coded-cb356b0/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/mkkabx30riyr1xhbiz1irg132q9bfbq6-vimplugin-color_coded-2017-10-30.drv’ failed with exit code 1
error: build of ‘/nix/store/mkkabx30riyr1xhbiz1irg132q9bfbq6-vimplugin-color_coded-2017-10-30.drv’ failed
```
