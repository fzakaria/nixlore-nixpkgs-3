From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partio: 1.1.0 -> 2018-03-01
Date: Fri, 02 Mar 2018 14:24:22 +0000
Message-ID: <36158.c369934123@nixpkgs.nixlore.dev>
In-Reply-To: <36158@nixpkgs.nixlore.dev>
References: <36158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36158#issuecomment-369934123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36158&attempt_id=ae88ca84-29ed-4ba2-9668-c1faa0be0716)

Partial log (click to expand)
```
Call Stack (most recent call first):
  /nix/store/f8fpahh907cfi7jzdk7hmwg0mvd1bpaq-cmake-3.10.2/share/cmake-3.10/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/f8fpahh907cfi7jzdk7hmwg0mvd1bpaq-cmake-3.10.2/share/cmake-3.10/Modules/FindGLUT.cmake:116 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:84 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-partio-2018-03-01.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/f4pgi4n5hd2sjpr59jklx3mg1jkzbx7p-partio-2018-03-01.drv' failed with exit code 1
error: build of '/nix/store/f4pgi4n5hd2sjpr59jklx3mg1jkzbx7p-partio-2018-03-01.drv' failed
```
