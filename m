From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.3.0 -> 3.3.2
Date: Fri, 20 Apr 2018 12:40:39 +0000
Message-ID: <39237.c383083134@nixpkgs.nixlore.dev>
In-Reply-To: <39237@nixpkgs.nixlore.dev>
References: <39237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39237#issuecomment-383083134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39237&attempt_id=c9d4ab6f-cea6-4043-b351-036df76018b3)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 684 files (updated 684)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2
shrinking /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2/lib/gzdoom/gzdoom
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2/lib  /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2/bin
patching script interpreter paths in /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2
checking for references to /build in /nix/store/vwaqc5kk5rfjq6qckwfpl02xz63d86cn-gzdoom-3.3.2...
```
