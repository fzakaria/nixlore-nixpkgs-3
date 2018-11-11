From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftrace: 0.9 -> 0.9.1
Date: Sun, 11 Nov 2018 10:37:05 +0000
Message-ID: <50228.c437659126@nixpkgs.nixlore.dev>
In-Reply-To: <50228@nixpkgs.nixlore.dev>
References: <50228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50228#issuecomment-437659126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50228&attempt_id=2001be4b-e927-44e9-9b12-17c6d4a32e8f)

Attempted: uftrace

Partial log (click to expand)
```
shrinking /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/lib/libmcount-nop.so
shrinking /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/lib/libmcount-fast-single.so
shrinking /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/lib/libmcount.so
shrinking /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/lib/libmcount-fast.so
shrinking /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/bin/uftrace
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/lib  /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1/bin
patching script interpreter paths in /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1
checking for references to /build in /nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1...
/nix/store/a0f9zz2b5604cz08a9r04gjh6kjg96rj-uftrace-0.9.1
```
