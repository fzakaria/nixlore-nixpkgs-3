From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 0.100.1 -> 0.100.2
Date: Tue, 16 Oct 2018 07:51:19 +0000
Message-ID: <48541.c430137122@nixpkgs.nixlore.dev>
In-Reply-To: <48541@nixpkgs.nixlore.dev>
References: <48541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48541#issuecomment-430137122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48541&attempt_id=9805e996-76c4-438e-a0ef-287e18bd09d8)

Attempted: clamav

Partial log (click to expand)
```
shrinking /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/sbin/clamd
shrinking /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/sbin/clamav-milter
gzipping man pages under /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/lib  /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/bin  /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/sbin
patching script interpreter paths in /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2
/nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/bin/clamav-config: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2...
moving /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/sbin/* to /nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2/bin
/nix/store/fk5clawlxk7lcla7ycwwsr9h2321j4hs-clamav-0.100.2
```
