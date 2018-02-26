From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:16:06 +0000
Message-ID: <35658.c368670479@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368670479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=5eaf84d8-f919-4449-a678-3aeec8e481c8)

Partial log (click to expand)
```
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:39 (message):
  Cannot determine Avro version number


-- Configuring incomplete, errors occurred!
See also "/build/avro-c-1.8.2/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/ypzvdzfw7gjaxxvg13h47xn35izcz3mp-avro-c-1.8.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/ypzvdzfw7gjaxxvg13h47xn35izcz3mp-avro-c-1.8.2.drv' failed
```
