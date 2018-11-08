From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trivial: tiny cleanups and fixes
Date: Thu, 08 Nov 2018 05:49:29 +0000
Message-ID: <49864.c436881173@nixpkgs.nixlore.dev>
In-Reply-To: <49864@nixpkgs.nixlore.dev>
References: <49864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49864#issuecomment-436881173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49864&attempt_id=e352fe59-1fb8-4b16-9dd9-cf8d3eed0430)

Attempted: espeak-ng, mesa

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2
shrinking /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/bin/espeak-ng
shrinking /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/bin/speak-ng
shrinking /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/lib/libespeak-ng-test.so.1.1.49
shrinking /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/lib/libespeak-ng.so.1.1.49
gzipping man pages under /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/lib  /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2/bin
patching script interpreter paths in /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2
checking for references to /build in /nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2...
```
