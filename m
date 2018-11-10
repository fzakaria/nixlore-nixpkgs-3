From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.109 -> 1.0.110
Date: Sat, 10 Nov 2018 10:37:51 +0000
Message-ID: <50155.c437574519@nixpkgs.nixlore.dev>
In-Reply-To: <50155@nixpkgs.nixlore.dev>
References: <50155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50155#issuecomment-437574519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50155&attempt_id=98dd66ee-7056-4292-be3a-65d17fe608fe)

Attempted: debootstrap

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110/man to /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110
gzipping man pages under /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110/bin
patching script interpreter paths in /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110
/nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110/bin/.debootstrap-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110...
/nix/store/wi8rnbcwgrj2ka1if7c4bv9j02bpkd4w-debootstrap-1.0.110
```
