From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 21 Oct 2018 16:10:30 +0000
Message-ID: <48734.c431681502@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431681502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=6c4d1017-2f3b-4e64-90ba-35f09844dcb6)

Attempted: cairo

Partial log (click to expand)
```
shrinking /nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev/bin/cairo-sphinx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev/lib  /nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev
/nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a1lzqh9g9jp896w3m993x0k3clnh7f5k-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/agprm3vgrw32hpfdlhc24psghwfl8si6-cairo-1.16.0-devdoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/agprm3vgrw32hpfdlhc24psghwfl8si6-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/agprm3vgrw32hpfdlhc24psghwfl8si6-cairo-1.16.0-devdoc...
```
