From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 19:48:57 +0000
Message-ID: <49549.c434823779@nixpkgs.nixlore.dev>
In-Reply-To: <49549@nixpkgs.nixlore.dev>
References: <49549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49549#issuecomment-434823779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49549&attempt_id=c7cd62db-a380-40ed-a8af-dc8c8f4215cb)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0x2s6r8m6qgdwnazg1kannbvmfafnvi1-openjpeg-2.3.0/lib  /nix/store/0x2s6r8m6qgdwnazg1kannbvmfafnvi1-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/0x2s6r8m6qgdwnazg1kannbvmfafnvi1-openjpeg-2.3.0
checking for references to /build in /nix/store/0x2s6r8m6qgdwnazg1kannbvmfafnvi1-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2x4jix9131ssz1gjiyjjkiz483p74d6g-openjpeg-2.3.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2x4jix9131ssz1gjiyjjkiz483p74d6g-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/2x4jix9131ssz1gjiyjjkiz483p74d6g-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/2x4jix9131ssz1gjiyjjkiz483p74d6g-openjpeg-2.3.0-dev...
/nix/store/0x2s6r8m6qgdwnazg1kannbvmfafnvi1-openjpeg-2.3.0
```
