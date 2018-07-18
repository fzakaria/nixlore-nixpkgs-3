From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Wed, 18 Jul 2018 13:45:24 +0000
Message-ID: <43530.c405936232@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-405936232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=6175352f-6616-4500-977b-57a6ae07150b)

Attempted: bazel

Partial log (click to expand)
```
building '/nix/store/b1x1yflwkw15hwvnypqwbj6fjlnc4r1d-bazel-0.15.1.drv'...
unpacking sources
unpacking source archive /nix/store/62081xrk8ipgcj9a0xm8dvcpk657sjfg-bazel-0.15.1-dist.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1531925814 of file ./.sandbox.sb
warning: file ./.sandbox.sb may be generated; SOURCE_DATE_EPOCH may be non-deterministic
patching sources
substitute(): ERROR: file 'src/main/java/com/google/devtools/build/lib/bazel/rules/BazelConfiguration.java' does not exist
builder for '/nix/store/b1x1yflwkw15hwvnypqwbj6fjlnc4r1d-bazel-0.15.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/b1x1yflwkw15hwvnypqwbj6fjlnc4r1d-bazel-0.15.1.drv' failed
```
