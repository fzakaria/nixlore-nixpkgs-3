From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Tue, 16 Oct 2018 06:13:36 +0000
Message-ID: <48521.c430113689@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-430113689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=f20f6238-3aed-45f5-9d37-b65a728c7cfb)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0
shrinking /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0/bin/flatc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0/lib  /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0/bin
patching script interpreter paths in /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0
checking for references to /build in /nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0...
/nix/store/2y14hsb7z8qf1p7rwh92wgqcbjpji021-flatbuffers-1.10.0
```
