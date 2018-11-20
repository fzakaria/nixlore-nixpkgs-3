From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpid: 2.0.30 -> 2.0.31
Date: Tue, 20 Nov 2018 02:19:34 +0000
Message-ID: <50815.c440112735@nixpkgs.nixlore.dev>
In-Reply-To: <50815@nixpkgs.nixlore.dev>
References: <50815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50815#issuecomment-440112735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50815&attempt_id=5b20283a-9c0f-4954-b2ff-4d878a032705)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/bin/acpi_listen
shrinking /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/sbin/acpid
shrinking /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/sbin/kacpimon
gzipping man pages under /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/bin  /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/sbin
patching script interpreter paths in /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31
checking for references to /build in /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31...
moving /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/sbin/* to /nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31/bin
/nix/store/adxjgg1dc4zhk3brgcwx815v2y0hwmxx-acpid-2.0.31
```
