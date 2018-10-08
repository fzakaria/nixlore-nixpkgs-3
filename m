From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 16:49:38 +0000
Message-ID: <48059.c427904688@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427904688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=ef425ce6-b9fa-4b0a-86dd-c583a4e4f39a)

Attempted: arrow-cpp

Partial log (click to expand)
```
  files.  If "double-conversion" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:386 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-arrow-cpp-0.11.0.drv-0/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/iqs2vj5phis5c9iaar5piyq307hldylb-arrow-cpp-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/iqs2vj5phis5c9iaar5piyq307hldylb-arrow-cpp-0.11.0.drv' failed
```
