From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.8 -> 1.8.9
Date: Mon, 26 Mar 2018 02:53:40 +0000
Message-ID: <37837.c376032226@nixpkgs.nixlore.dev>
In-Reply-To: <37837@nixpkgs.nixlore.dev>
References: <37837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37837#issuecomment-376032226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37837&attempt_id=7c84cce3-1e45-493a-bb11-7bbfed984dbb)

Attempted: openimageio

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openimageio-1.8.9.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openimageio-1.8.9.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/bvwf5z80fwjl2nw3ndz11rsrsm91nxf0-openimageio-1.8.9.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/bvwf5z80fwjl2nw3ndz11rsrsm91nxf0-openimageio-1.8.9.drv' failed
```
