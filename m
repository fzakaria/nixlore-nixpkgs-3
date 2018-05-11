From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Fri, 11 May 2018 05:14:46 +0000
Message-ID: <40228.c388261874@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-388261874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40228&attempt_id=a07cd8a2-de94-4234-8f19-8f9109c87c75)

Attempted: dmd

Partial log (click to expand)
```
3.247s PASS release64 std.parallelism
16.010s PASS release64 std.file
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/540f42qs5p6xsrvbhkr1j0v60clh066b-phobosUnittests-2.067.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/540f42qs5p6xsrvbhkr1j0v60clh066b-phobosUnittests-2.067.1
checking for references to /build in /nix/store/540f42qs5p6xsrvbhkr1j0v60clh066b-phobosUnittests-2.067.1...
warning: path '/nix/store/540f42qs5p6xsrvbhkr1j0v60clh066b-phobosUnittests-2.067.1' claims to be content-addressed but isn't
error: unexpected end-of-file
```
