From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: 0.5.0 -> 0.6.0
Date: Fri, 20 Apr 2018 08:15:49 +0000
Message-ID: <39198.c383020513@nixpkgs.nixlore.dev>
In-Reply-To: <39198@nixpkgs.nixlore.dev>
References: <39198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39198#issuecomment-383020513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39198&attempt_id=57d2781f-3d78-41bb-9163-9c7e9122c4c4)

Attempted: playerctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0
shrinking /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0/bin/playerctl
shrinking /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0/lib/libplayerctl-1.0.so.0.0.0
gzipping man pages under /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0/lib  /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0/bin
patching script interpreter paths in /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0
checking for references to /build in /nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0...
/nix/store/d4a17qmwv5gnwfscmr49hhyhqwrvjgs7-playerctl-0.6.0
```
