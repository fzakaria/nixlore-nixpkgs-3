From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:16:17 +0000
Message-ID: <35658.c368670530@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368670530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=b3905184-5986-4c5a-8a6c-11af9fb182ee)

Partial log (click to expand)
```
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:39 (message):
  Cannot determine Avro version number


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-avro-c-1.8.2.drv-0/avro-c-1.8.2/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/7h74ahw02vhwzrf1g10hk014j1jx6qqy-avro-c-1.8.2.drv’ failed with exit code 1
error: build of ‘/nix/store/7h74ahw02vhwzrf1g10hk014j1jx6qqy-avro-c-1.8.2.drv’ failed
```
