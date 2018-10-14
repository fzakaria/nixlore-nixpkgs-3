From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.14 -> 1.8.15
Date: Sun, 14 Oct 2018 11:14:44 +0000
Message-ID: <48389.c429617900@nixpkgs.nixlore.dev>
In-Reply-To: <48389@nixpkgs.nixlore.dev>
References: <48389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48389#issuecomment-429617900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48389&attempt_id=d424d906-57eb-4316-9e42-2774f54d3c7d)

Attempted: openimageio

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openimageio-1.8.15.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openimageio-1.8.15.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/1cl9yp5l3yyvd1vcrpqp4w60b9vkv0xb-openimageio-1.8.15.drv' failed with exit code 1
error: build of '/nix/store/1cl9yp5l3yyvd1vcrpqp4w60b9vkv0xb-openimageio-1.8.15.drv' failed
```
