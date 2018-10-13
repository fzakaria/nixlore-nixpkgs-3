From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sat, 13 Oct 2018 14:24:14 +0000
Message-ID: <48319.c429546276@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-429546276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48319&attempt_id=5e5ab543-8ecf-464a-bfd6-b9c0fa8cd8ad)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8dmmzfscy573id65bsf7glq79jgrmifs-nextcloud-14.0.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dmmzfscy573id65bsf7glq79jgrmifs-nextcloud-14.0.3/lib
patching script interpreter paths in /nix/store/8dmmzfscy573id65bsf7glq79jgrmifs-nextcloud-14.0.3
checking for references to /build in /nix/store/8dmmzfscy573id65bsf7glq79jgrmifs-nextcloud-14.0.3...
/nix/store/8dmmzfscy573id65bsf7glq79jgrmifs-nextcloud-14.0.3
```
