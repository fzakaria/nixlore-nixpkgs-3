From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2018_U5 -> 2018_U6
Date: Sat, 27 Oct 2018 12:37:31 +0000
Message-ID: <49245.c433616832@nixpkgs.nixlore.dev>
In-Reply-To: <49245@nixpkgs.nixlore.dev>
References: <49245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49245#issuecomment-433616832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49245&attempt_id=124b3e50-def2-4b01-a51a-99505ca02a9b)

Attempted: tbb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6
shrinking /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6/lib/libtbb.so.2
shrinking /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6/lib/libtbbmalloc_proxy.so.2
shrinking /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6/lib/libtbbmalloc.so.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6/lib
patching script interpreter paths in /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6
checking for references to /build in /nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6...
/nix/store/r9xd6cj1sf59iab2m6d1vrkc16j45fgj-tbb-2018_U6
```
