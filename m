From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.15 -> 1.8.16
Date: Fri, 09 Nov 2018 15:40:08 +0000
Message-ID: <50031.c437398047@nixpkgs.nixlore.dev>
In-Reply-To: <50031@nixpkgs.nixlore.dev>
References: <50031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50031#issuecomment-437398047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50031&attempt_id=b5abf50d-e4f6-4c88-8869-484778cc85b3)

Attempted: openimageio

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openimageio-1.8.16.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openimageio-1.8.16.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/yy41ynzdbp90vmiwcwjapivw4p9fi4z4-openimageio-1.8.16.drv' failed with exit code 1
error: build of '/nix/store/yy41ynzdbp90vmiwcwjapivw4p9fi4z4-openimageio-1.8.16.drv' failed
```
