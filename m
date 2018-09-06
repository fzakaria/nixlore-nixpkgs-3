From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otter-browser: 0.9.96 -> 0.9.99.3
Date: Thu, 06 Sep 2018 22:23:09 +0000
Message-ID: <46217.c419260378@nixpkgs.nixlore.dev>
In-Reply-To: <46217@nixpkgs.nixlore.dev>
References: <46217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46217#issuecomment-419260378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46217&attempt_id=f8a0a6f9-b4b6-4896-aabd-3ce7a5f59ab3)

Attempted: otter-browser

Partial log (click to expand)
```
 * Qt5MacExtras (required version >= 5.4.0)

CMake Error at CMakeLists.txt:591 (message):
  No web backends available!


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-otter-browser-0.9.99.3.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/w5rv7ic985chpczcc6a0y44f7h63k6y0-otter-browser-0.9.99.3.drv' failed with exit code 1
error: build of '/nix/store/w5rv7ic985chpczcc6a0y44f7h63k6y0-otter-browser-0.9.99.3.drv' failed
```
