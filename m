From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.1.3 -> 2.1.6
Date: Sat, 27 Oct 2018 03:17:28 +0000
Message-ID: <49205.c433586404@nixpkgs.nixlore.dev>
In-Reply-To: <49205@nixpkgs.nixlore.dev>
References: <49205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49205#issuecomment-433586404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49205&attempt_id=545944df-19ba-4e59-a0a7-ea42ab8fcf42)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.1.6'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6
shrinking /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6/lib/pgroonga.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6/lib  /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6/bin
patching script interpreter paths in /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6
checking for references to /build in /nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6...
/nix/store/bbqd1fykl8kqqibk06rffgbwb5166dcd-pgroonga-2.1.6
```
