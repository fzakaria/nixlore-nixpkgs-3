From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-what: 1.18 -> 1.19
Date: Thu, 08 Nov 2018 15:45:00 +0000
Message-ID: <49909.c437042645@nixpkgs.nixlore.dev>
In-Reply-To: <49909@nixpkgs.nixlore.dev>
References: <49909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49909#issuecomment-437042645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49909&attempt_id=6cba3392-ca6d-48ed-b379-84072f78ee63)

Attempted: virt-what

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19
shrinking /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/libexec/virt-what-cpuid-helper
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/libexec  /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/sbin
patching script interpreter paths in /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19
/nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/sbin/virt-what: interpreter directive changed from "/bin/sh -" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -"
checking for references to /build in /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19...
moving /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/sbin/* to /nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19/bin
/nix/store/8xmkwrg1l45lq84z3v2qh1vchv43z2cy-virt-what-1.19
```
