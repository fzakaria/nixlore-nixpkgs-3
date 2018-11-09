From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.6 -> 3.8.7
Date: Fri, 09 Nov 2018 19:21:18 +0000
Message-ID: <50053.c437466903@nixpkgs.nixlore.dev>
In-Reply-To: <50053@nixpkgs.nixlore.dev>
References: <50053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50053#issuecomment-437466903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50053&attempt_id=f2624718-f0a9-463c-aaa3-83c955c8b7d4)

Attempted: mlterm

Partial log (click to expand)
```
shrinking /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/lib/mef/libmef_kokr.so
shrinking /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/lib/mef/libmef_8bits.so
shrinking /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/lib/mef/libmef_jajp.so
shrinking /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/lib/libmef.so.2.0.0
gzipping man pages under /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/lib  /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/libexec  /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7/bin
patching script interpreter paths in /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7
checking for references to /build in /nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7...
/nix/store/m6gjyfnisj6yk6w7ll4m7zjyzjkkvlpp-mlterm-3.8.7
```
