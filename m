From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.8.0 -> 1.9.0
Date: Wed, 11 Apr 2018 07:23:30 +0000
Message-ID: <38731.c380353849@nixpkgs.nixlore.dev>
In-Reply-To: <38731@nixpkgs.nixlore.dev>
References: <38731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38731#issuecomment-380353849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38731&attempt_id=2412e663-a7e0-4b92-a579-9e3661c42a2b)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0
shrinking /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0/bin/flatc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0/lib  /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0/bin
patching script interpreter paths in /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0
checking for references to /build in /nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0...
/nix/store/708wrf0qg4gnhlqqwzp77fwmgi8axrhy-flatbuffers-1.9.0
```
