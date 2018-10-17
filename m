From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 03:17:41 +0000
Message-ID: <48602.c430475349@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430475349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=62b9993d-7ec5-4aea-8cfb-2092da945da4)

Attempted: boost, sqlite

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bk8iir6ianzs9w110ybmrm85k9cn4vn-boost-1.67_0/lib
patching script interpreter paths in /nix/store/2bk8iir6ianzs9w110ybmrm85k9cn4vn-boost-1.67_0
checking for references to /build in /nix/store/2bk8iir6ianzs9w110ybmrm85k9cn4vn-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/d12jrk90dian2vxlwwbw9xvhc462114f-boost-1.67_0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d12jrk90dian2vxlwwbw9xvhc462114f-boost-1.67_0-dev
checking for references to /build in /nix/store/d12jrk90dian2vxlwwbw9xvhc462114f-boost-1.67_0-dev...
/nix/store/2bk8iir6ianzs9w110ybmrm85k9cn4vn-boost-1.67_0
/nix/store/ids1d30hxlf61hy1zchcw732a4i5zp35-sqlite-3.24.0-bin
```
