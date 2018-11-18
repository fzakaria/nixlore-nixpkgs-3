From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.3 -> 4.6.4
Date: Sun, 18 Nov 2018 09:34:00 +0000
Message-ID: <50568.c439679437@nixpkgs.nixlore.dev>
In-Reply-To: <50568@nixpkgs.nixlore.dev>
References: <50568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50568#issuecomment-439679437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50568&attempt_id=1507bfb2-cd99-4811-a82e-dabdd8131912)

Attempted: sleuthkit

Partial log (click to expand)
```
shrinking /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4/lib/libtsk.so.13.4.5
gzipping man pages under /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4/lib  /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4/bin
patching script interpreter paths in /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/9z5igswbx3y3cw0gyz6d99vszs697zw8-sleuthkit-4.6.4...
```
