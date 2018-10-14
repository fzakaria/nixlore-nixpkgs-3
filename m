From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.94 -> 2.4.95
Date: Sun, 14 Oct 2018 14:45:49 +0000
Message-ID: <48413.c429632204@nixpkgs.nixlore.dev>
In-Reply-To: <48413@nixpkgs.nixlore.dev>
References: <48413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48413#issuecomment-429632204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48413&attempt_id=a3e5ebd2-6d7e-47a8-afa8-a669db87965c)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin/modeprint
shrinking /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin/kms-universal-planes
shrinking /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin/modetest
shrinking /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin/drmdevice
shrinking /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin/kmstest
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin/bin
patching script interpreter paths in /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin
checking for references to /build in /nix/store/hgqcdypznhj7nymx7j5s7zpsfyb45bdm-libdrm-2.4.95-bin...
/nix/store/29nznkds9jlja18bkfjh3dskrrzw7prs-libdrm-2.4.95
```
