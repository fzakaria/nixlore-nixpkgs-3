From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtermcontrol: 3.3 -> 3.4
Date: Thu, 12 Apr 2018 05:21:55 +0000
Message-ID: <38821.c380681661@nixpkgs.nixlore.dev>
In-Reply-To: <38821@nixpkgs.nixlore.dev>
References: <38821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38821#issuecomment-380681661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38821&attempt_id=162235d3-1150-41bc-a603-b0e044f9919d)

Attempted: xtermcontrol

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xtermcontrol-3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4
shrinking /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4/bin/xtermcontrol
gzipping man pages under /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4/bin
patching script interpreter paths in /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4
checking for references to /build in /nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4...
/nix/store/z2ghy90cwl9wvl3vbrwimb4a52kx7rmj-xtermcontrol-3.4
```
