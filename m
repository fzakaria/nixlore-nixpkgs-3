From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xidlehook: 0.6.0 -> 0.6.1
Date: Sat, 24 Nov 2018 09:20:11 +0000
Message-ID: <50550.c441354486@nixpkgs.nixlore.dev>
In-Reply-To: <50550@nixpkgs.nixlore.dev>
References: <50550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50550#issuecomment-441354486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50550&attempt_id=2479e95a-54cd-46a0-84b9-c56e8a66e5ad)

Attempted: xidlehook

Partial log (click to expand)
```
   Compiling failure v0.1.3
   Compiling xidlehook v0.6.1 (/private/tmp/nix-build-xidlehook-0.6.1.drv-0/source)
    Finished release [optimized] target(s) in 1m 14s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvbcgygcjvvyxk38dr38d0rc3a8f4zjn-xidlehook-0.6.1
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvbcgygcjvvyxk38dr38d0rc3a8f4zjn-xidlehook-0.6.1/bin
patching script interpreter paths in /nix/store/pvbcgygcjvvyxk38dr38d0rc3a8f4zjn-xidlehook-0.6.1
/nix/store/pvbcgygcjvvyxk38dr38d0rc3a8f4zjn-xidlehook-0.6.1
```
