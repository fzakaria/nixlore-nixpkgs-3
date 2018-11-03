From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Sat, 03 Nov 2018 10:08:32 +0000
Message-ID: <48496.c435575865@nixpkgs.nixlore.dev>
In-Reply-To: <48496@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#issuecomment-435575865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48496&attempt_id=a3d8a6b2-c578-4406-9aab-5f239e553786)

Attempted: linuxPackages_4_14.bpftrace

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27/man to /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27
shrinking /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27/bin/bpftrace
gzipping man pages under /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27/bin
patching script interpreter paths in /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27
checking for references to /build in /nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27...
/nix/store/s42riqc6amn9dcsf7l0g8yg09z90zb55-bpftrace-unstable-2018-10-27
```
