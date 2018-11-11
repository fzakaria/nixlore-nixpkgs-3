From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Sun, 11 Nov 2018 14:09:37 +0000
Message-ID: <49138.c437673197@nixpkgs.nixlore.dev>
In-Reply-To: <49138@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#issuecomment-437673197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49138&attempt_id=8c67835a-f8c6-4575-95b4-8c470635ab9b)

Attempted: altcoins.wownero

Partial log (click to expand)
```
shrinking /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin/wownero-blockchain-import
shrinking /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin/wownerod
shrinking /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin/wownero-blockchain-export
shrinking /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin/wownero-wallet-cli
shrinking /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin/wownero-blockchain-blackball
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/lib  /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0/bin
patching script interpreter paths in /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0
checking for references to /build in /nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0...
/nix/store/2qw0bls21g1j6v6lsm9lwag1pv6pi4yn-wownero-0.4.0.0
```
