From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: No more darwin conditionals
Date: Tue, 03 Apr 2018 17:33:48 +0000
Message-ID: <38399.c378333048@nixpkgs.nixlore.dev>
In-Reply-To: <38399@nixpkgs.nixlore.dev>
References: <38399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38399#issuecomment-378333048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38399&attempt_id=07cbce1a-86d3-4643-9bc1-af981c352bf5)

Attempted: binutils

Partial log (click to expand)
```
building '/nix/store/pnqv90y6hv0icpp0l1v8iqshlxx5czn6-binutils-wrapper-2.28.1.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/ry5c3rl7r4kyj08x778lxawx9b11pd14-binutils-wrapper-2.28.1
Using dynamic linker: '/usr/lib/dyld'
/nix/store/ry5c3rl7r4kyj08x778lxawx9b11pd14-binutils-wrapper-2.28.1
```
