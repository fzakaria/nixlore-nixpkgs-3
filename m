From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.3 -> 1.0.4
Date: Sun, 18 Nov 2018 19:31:01 +0000
Message-ID: <50594.c439718901@nixpkgs.nixlore.dev>
In-Reply-To: <50594@nixpkgs.nixlore.dev>
References: <50594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50594#issuecomment-439718901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50594&attempt_id=b7317877-194c-45a7-afcd-14dc609888ce)

Attempted: aws-rotate-key

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin
shrinking /nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin/bin/aws-rotate-key
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin/bin
patching script interpreter paths in /nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin
checking for references to /build in /nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/7lmc2wjw3fkbwgk68b4swdr0g8xrz9df-aws-rotate-key-1.0.4-bin
```
