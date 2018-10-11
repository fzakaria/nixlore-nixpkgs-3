From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.94 -> 2.4.95
Date: Thu, 11 Oct 2018 15:42:52 +0000
Message-ID: <48217.c429005535@nixpkgs.nixlore.dev>
In-Reply-To: <48217@nixpkgs.nixlore.dev>
References: <48217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48217#issuecomment-429005535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48217&attempt_id=16bafb45-316a-4ce5-af74-b844f2d6c3af)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin/modeprint
shrinking /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin/kmstest
shrinking /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin/proptest
shrinking /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin/drmdevice
shrinking /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin/kms-steal-crtc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin/bin
patching script interpreter paths in /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin
checking for references to /build in /nix/store/jrq36s4cl55jnlbfcxcbvar1kjxrnd5l-libdrm-2.4.95-bin...
/nix/store/1nhxs5bgkc36i4kmizb3ih719yav371c-libdrm-2.4.95
```
