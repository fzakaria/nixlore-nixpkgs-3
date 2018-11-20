From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.3 -> 1.8.4
Date: Tue, 20 Nov 2018 03:54:31 +0000
Message-ID: <50825.c440129115@nixpkgs.nixlore.dev>
In-Reply-To: <50825@nixpkgs.nixlore.dev>
References: <50825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50825#issuecomment-440129115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50825&attempt_id=2ab09dba-3b0a-48cd-8522-c655bfa8dce7)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4
shrinking /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4/bin/babeld
gzipping man pages under /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4/bin
patching script interpreter paths in /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4
checking for references to /build in /nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4...
/nix/store/ghkkn7pi3rvly3dl9w470fsvgzg9b765-babeld-1.8.4
```
