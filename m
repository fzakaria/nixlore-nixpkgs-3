From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.8.0 -> 6.9.0
Date: Fri, 09 Nov 2018 12:50:15 +0000
Message-ID: <50015.c437350331@nixpkgs.nixlore.dev>
In-Reply-To: <50015@nixpkgs.nixlore.dev>
References: <50015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50015#issuecomment-437350331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50015&attempt_id=a5dcffbb-8187-4a77-8126-9af03a82b961)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0/lib  /nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0/bin
patching script interpreter paths in /nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0
/nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0...
/nix/store/hcxrn5cczkp298b3g8gf690flmwpkq7g-pmd-6.9.0
```
