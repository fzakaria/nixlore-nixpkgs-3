From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 27 Mar 2018 11:06:10 +0000
Message-ID: <37908.c376485469@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-376485469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37908&attempt_id=f1f52694-49a3-40bc-9b3a-1ba1e6bb96c2)

Attempted: openclonk

Partial log (click to expand)
```
  Aborting.
Call Stack (most recent call first):
  CMakeLists.txt:190 (REQUIRE_CXX_SOURCE_COMPILES)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-openclonk-8.1.drv-0/openclonk-release-8.1-src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-openclonk-8.1.drv-0/openclonk-release-8.1-src/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/g1m6lghcbw3zam5aagnrmhxlaiyaqcya-openclonk-8.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/g1m6lghcbw3zam5aagnrmhxlaiyaqcya-openclonk-8.1.drv' failed
```
