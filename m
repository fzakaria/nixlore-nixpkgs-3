From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strelka: init 2.9.5
Date: Sun, 19 Aug 2018 10:13:30 +0000
Message-ID: <44250.c414117482@nixpkgs.nixlore.dev>
In-Reply-To: <44250@nixpkgs.nixlore.dev>
References: <44250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44250#issuecomment-414117482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44250&attempt_id=a576b6b4-b376-467e-b270-6375e0f02d6f)

Attempted: strelka

Partial log (click to expand)
```
  Failed to build boost library 1.58.0.  See build log:
  /build/source/build/bootstrap/boost/boost.build.error.txt
Call Stack (most recent call first):
  CMakeLists.txt:209 (include)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/lvv7cj9i7dizgakzi48xfd1n7dnc20lf-strelka-2.9.5.drv' failed with exit code 1
error: build of '/nix/store/lvv7cj9i7dizgakzi48xfd1n7dnc20lf-strelka-2.9.5.drv' failed
```
