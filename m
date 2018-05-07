From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mydumper: 0.9.3 -> 0.9.5
Date: Mon, 07 May 2018 08:48:16 +0000
Message-ID: <40085.c387000754@nixpkgs.nixlore.dev>
In-Reply-To: <40085@nixpkgs.nixlore.dev>
References: <40085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40085#issuecomment-387000754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40085&attempt_id=36b594d4-8efc-48cd-8c2e-79a78553bc9a)

Attempted: mydumper

Partial log (click to expand)
```
    linked by target "myloader" in directory /tmp/nix-build-mydumper-0.9.5.drv-0/source
    linked by target "mydumper" in directory /tmp/nix-build-mydumper-0.9.5.drv-0/source
ZLIB_LIBRARY
    linked by target "myloader" in directory /tmp/nix-build-mydumper-0.9.5.drv-0/source
    linked by target "mydumper" in directory /tmp/nix-build-mydumper-0.9.5.drv-0/source

-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-mydumper-0.9.5.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/dynxq6kqj2kmrp4x0gvbhvp0ldigq3fl-mydumper-0.9.5.drv' failed with exit code 1
error: build of '/nix/store/dynxq6kqj2kmrp4x0gvbhvp0ldigq3fl-mydumper-0.9.5.drv' failed
```
