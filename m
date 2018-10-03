From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Wed, 03 Oct 2018 18:50:03 +0000
Message-ID: <47780.c426754310@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-426754310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=c38e9bb1-8dad-4a9a-8b5d-58682285ae98)

Attempted: iptables

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0/lib  /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0/bin  /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0/sbin
patching script interpreter paths in /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0
checking for references to /build in /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0...
moving /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0/sbin/* to /nix/store/ipshb6irpy6a4l9n7gcnfy5g4xdm9dsn-iptables-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/js5a4x16prkl7njyinqdzc05v9q1ggjs-iptables-1.8.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/js5a4x16prkl7njyinqdzc05v9q1ggjs-iptables-1.8.0-dev/lib
patching script interpreter paths in /nix/store/js5a4x16prkl7njyinqdzc05v9q1ggjs-iptables-1.8.0-dev
checking for references to /build in /nix/store/js5a4x16prkl7njyinqdzc05v9q1ggjs-iptables-1.8.0-dev...
```
