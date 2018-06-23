From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.65.0 -> 0.66.0
Date: Sat, 23 Jun 2018 20:41:52 +0000
Message-ID: <42460.c399709468@nixpkgs.nixlore.dev>
In-Reply-To: <42460@nixpkgs.nixlore.dev>
References: <42460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42460#issuecomment-399709468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42460&attempt_id=6415426d-d977-4900-ad26-cd3a0988dd00)

Attempted: poppler_utils

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:1 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-poppler-utils-0.66.0.drv-0/poppler-0.66.0/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-poppler-utils-0.66.0.drv-0/poppler-0.66.0/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/hwzja5j3xkvaslmgpb32mb0sk44l0ql8-poppler-utils-0.66.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/hwzja5j3xkvaslmgpb32mb0sk44l0ql8-poppler-utils-0.66.0.drv' failed
```
