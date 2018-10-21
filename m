From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.14.2 -> 1.16.0
Date: Sun, 21 Oct 2018 07:31:26 +0000
Message-ID: <48347.c431646025@nixpkgs.nixlore.dev>
In-Reply-To: <48347@nixpkgs.nixlore.dev>
References: <48347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48347#issuecomment-431646025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48347&attempt_id=4d91b270-2e98-4145-975f-f22a1bbf74b1)

Attempted: libv4l

Partial log (click to expand)
```
shrinking /nix/store/icqg9ylw9p9yfqjagvq5dwzqihmk7s3i-v4l-utils-1.16.0/lib/libv4lconvert.so.0.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/icqg9ylw9p9yfqjagvq5dwzqihmk7s3i-v4l-utils-1.16.0/lib
patching script interpreter paths in /nix/store/icqg9ylw9p9yfqjagvq5dwzqihmk7s3i-v4l-utils-1.16.0
checking for references to /build in /nix/store/icqg9ylw9p9yfqjagvq5dwzqihmk7s3i-v4l-utils-1.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vqqly4rzpizmzvl1kqlg9qhqrf88ziks-v4l-utils-1.16.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqqly4rzpizmzvl1kqlg9qhqrf88ziks-v4l-utils-1.16.0-dev/lib
patching script interpreter paths in /nix/store/vqqly4rzpizmzvl1kqlg9qhqrf88ziks-v4l-utils-1.16.0-dev
checking for references to /build in /nix/store/vqqly4rzpizmzvl1kqlg9qhqrf88ziks-v4l-utils-1.16.0-dev...
```
