From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 14:04:12 +0000
Message-ID: <38738.c381145708@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381145708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38738&attempt_id=70475e20-c055-4444-acfc-75b43a0818e5)

Attempted: i3pystatus

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11/lib  /nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11/bin
patching script interpreter paths in /nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11
checking for references to /build in /nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11...
wrapping `/nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11/bin/i3pystatus-setting-util'...
wrapping `/nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11/bin/i3pystatus'...
/nix/store/q3fgn9jm2riny6rslhnwypa5b38d4h3z-i3pystatus-unstable-2018-04-11
```
