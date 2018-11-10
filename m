From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.56 -> 9.58
Date: Sat, 10 Nov 2018 01:11:36 +0000
Message-ID: <50098.c437543420@nixpkgs.nixlore.dev>
In-Reply-To: <50098@nixpkgs.nixlore.dev>
References: <50098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50098#issuecomment-437543420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50098&attempt_id=b75e5507-7708-452e-abd5-7c98405d3bb6)

Attempted: hdparm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58
shrinking /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58/sbin/hdparm
gzipping man pages under /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58/sbin
patching script interpreter paths in /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58
checking for references to /build in /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58...
moving /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58/sbin/* to /nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58/bin
/nix/store/q0saaijyb8xhhg91ljkbanm67jykjby1-hdparm-9.58
```
