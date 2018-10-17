From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.2 -> 0.9.3
Date: Wed, 17 Oct 2018 14:06:15 +0000
Message-ID: <48627.c430642371@nixpkgs.nixlore.dev>
In-Reply-To: <48627@nixpkgs.nixlore.dev>
References: <48627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48627#issuecomment-430642371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48627&attempt_id=7b461ee5-1550-4569-824e-1828de44e25e)

Attempted: restic

Partial log (click to expand)
```
shrinking /nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin/bin
patching script interpreter paths in /nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin
checking for references to /build in /nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin...
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/bm2qhc1jcgjn4db61zkzcpylmv3kfwin-restic-0.9.3-bin
```
