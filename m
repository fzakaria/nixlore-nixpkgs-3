From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaUtils: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:23:13 +0000
Message-ID: <49237.c433612220@nixpkgs.nixlore.dev>
In-Reply-To: <49237@nixpkgs.nixlore.dev>
References: <49237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49237#issuecomment-433612220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49237&attempt_id=575a96cc-77de-431a-b55c-c3afc390a2d5)

Attempted: alsaUtils

Partial log (click to expand)
```
shrinking /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin/alsactl
gzipping man pages under /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/lib  /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/bin  /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin
patching script interpreter paths in /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7
/nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin/alsa-info.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin/alsaconf: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin/alsabat-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7...
moving /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/sbin/* to /nix/store/az2y90daxik4ijpqlwb19p4b29y57p0s-alsa-utils-1.1.7/bin
```
