From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 7.0 -> 7.1
Date: Sun, 28 Oct 2018 10:38:52 +0000
Message-ID: <49232.c433693469@nixpkgs.nixlore.dev>
In-Reply-To: <49232@nixpkgs.nixlore.dev>
References: <49232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49232#issuecomment-433693469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49232&attempt_id=f2310e90-f2e3-456a-bdbb-5a3776673b9c)

Attempted: racket-minimal

Partial log (click to expand)
```
shrinking /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/lib/racket/starter
shrinking /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/bin/.racket-wrapped
gzipping man pages under /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/lib  /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/bin
patching script interpreter paths in /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1
/nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1...
wrong ELF type
/nix/store/q3vs06mr9025nrfw59jnd8xx27wp226c-racket-minimal-7.1
```
