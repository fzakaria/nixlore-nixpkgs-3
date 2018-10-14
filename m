From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 14 Oct 2018 10:33:37 +0000
Message-ID: <48383.c429614375@nixpkgs.nixlore.dev>
In-Reply-To: <48383@nixpkgs.nixlore.dev>
References: <48383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48383#issuecomment-429614375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48383&attempt_id=5fade2c7-0377-4e39-9e4b-a0c2b6d205cc)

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
