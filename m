From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.9 -> 1.8.14
Date: Thu, 06 Sep 2018 23:35:12 +0000
Message-ID: <46232.c419274585@nixpkgs.nixlore.dev>
In-Reply-To: <46232@nixpkgs.nixlore.dev>
References: <46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46232#issuecomment-419274585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46232&attempt_id=d48985e5-c35f-43c9-affc-40775d8d914d)

Attempted: openimageio

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openimageio-1.8.14.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openimageio-1.8.14.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/2rl273xl1474dx0zpbs7k5kk38ag1vr2-openimageio-1.8.14.drv' failed with exit code 1
error: build of '/nix/store/2rl273xl1474dx0zpbs7k5kk38ag1vr2-openimageio-1.8.14.drv' failed
```
