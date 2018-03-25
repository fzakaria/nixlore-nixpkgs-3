From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Sun, 25 Mar 2018 19:35:56 +0000
Message-ID: <31637.c375996964@nixpkgs.nixlore.dev>
In-Reply-To: <31637@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#issuecomment-375996964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31637&attempt_id=fb1f8319-c496-45f9-9d0b-24c93098a935)

Attempted: blender

Partial log (click to expand)
```
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openimageio-1.8.8.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openimageio-1.8.8.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/afcvpahd0hcdv9n9n4sf5215ljxdbyh6-openimageio-1.8.8.drv' failed with exit code 1
cannot build derivation '/nix/store/gynk8l0mrg93ah7r053cjcgfhnshxcsf-blender-2.79a.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gynk8l0mrg93ah7r053cjcgfhnshxcsf-blender-2.79a.drv' failed
```
