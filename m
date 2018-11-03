From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.29.1 -> 0.29.2
Date: Sat, 03 Nov 2018 01:44:34 +0000
Message-ID: <49664.c435551334@nixpkgs.nixlore.dev>
In-Reply-To: <49664@nixpkgs.nixlore.dev>
References: <49664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49664#issuecomment-435551334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49664&attempt_id=078f01cf-eab3-40c7-b047-1323c3ca293b)

Attempted: bup

Partial log (click to expand)
```
        /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2/lib/bup/web/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2
shrinking /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2/lib/bup/bup/_helpers.so
gzipping man pages under /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2/lib  /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2/bin
patching script interpreter paths in /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2
checking for references to /build in /nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2...
/nix/store/r8sgqgk60gs82x0b2yfdz129hm1pzqpi-bup-0.29.2
```
