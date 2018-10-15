From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.4 -> 0.25.0
Date: Mon, 15 Oct 2018 06:21:07 +0000
Message-ID: <48449.c429721879@nixpkgs.nixlore.dev>
In-Reply-To: <48449@nixpkgs.nixlore.dev>
References: <48449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48449#issuecomment-429721879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48449&attempt_id=ab401f0d-4d06-4409-8837-7854e83b0341)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
cp build/release/stable /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6
shrinking /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6/bin/stable
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6/bin
patching script interpreter paths in /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6
checking for references to /build in /nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6...
/nix/store/d2yl0pl57zr69q5h6b25rz13363y41s7-ponyc-0.25.0
/nix/store/17y3c81fayqfvs5rdb9zzhj06zbwh2f1-pony-stable-0.1.6
```
