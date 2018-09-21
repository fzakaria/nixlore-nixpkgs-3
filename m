From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.11.3 -> 1.12.0
Date: Fri, 21 Sep 2018 15:56:35 +0000
Message-ID: <47119.c423584126@nixpkgs.nixlore.dev>
In-Reply-To: <47119@nixpkgs.nixlore.dev>
References: <47119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47119#issuecomment-423584126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47119&attempt_id=6fd3448f-84c8-49e8-a26d-fe43e3a1a567)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w719lsyy0bs3v6k9y1lrdc7q7zaxkyzz-libinput-1.12.0/lib
patching script interpreter paths in /nix/store/w719lsyy0bs3v6k9y1lrdc7q7zaxkyzz-libinput-1.12.0
checking for references to /build in /nix/store/w719lsyy0bs3v6k9y1lrdc7q7zaxkyzz-libinput-1.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/8lz0c3hw0r8r9wy9k6ki92i81f1q11kq-libinput-1.12.0-dev
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lz0c3hw0r8r9wy9k6ki92i81f1q11kq-libinput-1.12.0-dev/lib
patching script interpreter paths in /nix/store/8lz0c3hw0r8r9wy9k6ki92i81f1q11kq-libinput-1.12.0-dev
checking for references to /build in /nix/store/8lz0c3hw0r8r9wy9k6ki92i81f1q11kq-libinput-1.12.0-dev...
/nix/store/7rll71vg7gmn5574ga8fvagy1hkllrs5-libinput-1.12.0-bin
```
