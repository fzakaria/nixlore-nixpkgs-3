From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.2 -> 2.4.3
Date: Thu, 08 Nov 2018 20:59:45 +0000
Message-ID: <49942.c437153766@nixpkgs.nixlore.dev>
In-Reply-To: <49942@nixpkgs.nixlore.dev>
References: <49942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49942#issuecomment-437153766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49942&attempt_id=f954107e-5134-4076-ae6e-3c46b687820c)

Attempted: smcroute

Partial log (click to expand)
```
shrinking /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/sbin/smcroutectl
shrinking /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/sbin/smcrouted
gzipping man pages under /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/lib  /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/sbin
patching script interpreter paths in /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3
/nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/sbin/smcroute: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3...
moving /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/sbin/* to /nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3/bin
/nix/store/xh8w16i77zfzpz2fnd5kam72qgcf6mcw-smcroute-2.4.3
```
