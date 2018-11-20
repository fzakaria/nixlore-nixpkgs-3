From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Tue, 20 Nov 2018 00:51:57 +0000
Message-ID: <50212.c440096023@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-440096023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=e4af9657-1e1e-4b2e-bab1-ddca04b5ab28)

Attempted: qemu, talloc

Partial log (click to expand)
```
checking for references to /build in /nix/store/7iww4d7acalw05ikxbhprnyj15dlfsc9-qemu-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/7iww4d7acalw05ikxbhprnyj15dlfsc9-qemu-3.0.0
/nix/store/0hnlzq0rhnbiz6j2f1yjx3hhv91hx3x0-talloc-2.1.14
```
