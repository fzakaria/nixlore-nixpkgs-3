From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.14.2 -> 1.16.0
Date: Sun, 14 Oct 2018 00:21:04 +0000
Message-ID: <48347.c429586068@nixpkgs.nixlore.dev>
In-Reply-To: <48347@nixpkgs.nixlore.dev>
References: <48347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48347#issuecomment-429586068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48347&attempt_id=e64b1ced-4c97-4f6d-96cd-e19f9b6fb068)

Attempted: libv4l

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbdf3gqi63kh2q9rdnnrvnrcng2ib1hz-v4l-utils-1.16.0/lib
patching script interpreter paths in /nix/store/vbdf3gqi63kh2q9rdnnrvnrcng2ib1hz-v4l-utils-1.16.0
checking for references to /build in /nix/store/vbdf3gqi63kh2q9rdnnrvnrcng2ib1hz-v4l-utils-1.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/r00gmddidph29lirf8xay5sdzkp3hnkk-v4l-utils-1.16.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r00gmddidph29lirf8xay5sdzkp3hnkk-v4l-utils-1.16.0-dev/lib
patching script interpreter paths in /nix/store/r00gmddidph29lirf8xay5sdzkp3hnkk-v4l-utils-1.16.0-dev
checking for references to /build in /nix/store/r00gmddidph29lirf8xay5sdzkp3hnkk-v4l-utils-1.16.0-dev...
/nix/store/vbdf3gqi63kh2q9rdnnrvnrcng2ib1hz-v4l-utils-1.16.0
```
