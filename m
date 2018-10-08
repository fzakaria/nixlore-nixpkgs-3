From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 16:50:02 +0000
Message-ID: <48059.c427904814@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427904814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=7372cd86-5856-4a51-be72-53a70572849b)

Attempted: arrow-cpp

Partial log (click to expand)
```
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:386 (include)


-- Configuring incomplete, errors occurred!
See also "/build/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeOutput.log".
See also "/build/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/5sh2k1g40d70lgbp84bn1flb7bl15jiz-arrow-cpp-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/5sh2k1g40d70lgbp84bn1flb7bl15jiz-arrow-cpp-0.11.0.drv' failed
```
