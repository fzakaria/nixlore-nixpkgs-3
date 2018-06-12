From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 91 -> 95
Date: Tue, 12 Jun 2018 00:07:24 +0000
Message-ID: <41870.c396424477@nixpkgs.nixlore.dev>
In-Reply-To: <41870@nixpkgs.nixlore.dev>
References: <41870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41870#issuecomment-396424477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41870&attempt_id=382f59a7-f4c7-4f5b-8645-1771eef300bc)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95
gzipping man pages under /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95/lib  /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95/bin
patching script interpreter paths in /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95
checking for references to /build in /nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95...
wrapping `/nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95/bin/diffoscope'...
/nix/store/qf3f2k485gq6sa18d4fsksrb7hc8z3ga-diffoscope-95
```
