From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.5 -> 1.2.6
Date: Sat, 10 Nov 2018 06:51:16 +0000
Message-ID: <50132.c437563243@nixpkgs.nixlore.dev>
In-Reply-To: <50132@nixpkgs.nixlore.dev>
References: <50132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50132#issuecomment-437563243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50132&attempt_id=395edcd4-5e59-474e-b9cf-ba231ab6727c)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6
shrinking /nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6/bin/fwup
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6/bin
patching script interpreter paths in /nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6
/nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6...
/nix/store/yds2bnjknzp8pk4anklxi60s0g7vmbzw-fwup-1.2.6
```
