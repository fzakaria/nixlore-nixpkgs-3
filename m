From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.1.0 -> 5.0.0
Date: Sat, 10 Nov 2018 03:48:19 +0000
Message-ID: <50114.c437555735@nixpkgs.nixlore.dev>
In-Reply-To: <50114@nixpkgs.nixlore.dev>
References: <50114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50114#issuecomment-437555735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50114&attempt_id=3ee01b2a-b3f9-4e7f-9f6f-7d2b6c521590)

Attempted: flacon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0
shrinking /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0/bin
patching script interpreter paths in /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0
checking for references to /build in /nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/7jlac87hssbfmgbbwx9250jpd62d516i-flacon-5.0.0
```
