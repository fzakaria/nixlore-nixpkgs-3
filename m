From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.rpm: 4.14.2 -> 4.14.2.1
Date: Tue, 23 Oct 2018 17:53:09 +0000
Message-ID: <48903.c432351759@nixpkgs.nixlore.dev>
In-Reply-To: <48903@nixpkgs.nixlore.dev>
References: <48903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48903#issuecomment-432351759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48903&attempt_id=6755d5bd-f0e4-4d5e-ac9d-771ccbfa1f63)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lz09lg2k27fj5p90016kcz4plaxg22f6-rpm-4.14.2.1-dev/lib
patching script interpreter paths in /nix/store/lz09lg2k27fj5p90016kcz4plaxg22f6-rpm-4.14.2.1-dev
checking for references to /build in /nix/store/lz09lg2k27fj5p90016kcz4plaxg22f6-rpm-4.14.2.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zagdbr6y6272b34y8rxlrw7q5kkbxvp3-rpm-4.14.2.1-man
gzipping man pages under /nix/store/zagdbr6y6272b34y8rxlrw7q5kkbxvp3-rpm-4.14.2.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zagdbr6y6272b34y8rxlrw7q5kkbxvp3-rpm-4.14.2.1-man
checking for references to /build in /nix/store/zagdbr6y6272b34y8rxlrw7q5kkbxvp3-rpm-4.14.2.1-man...
/nix/store/a4mv5pcgfj51h2401skzwfnvwza82hwd-rpm-4.14.2.1
```
