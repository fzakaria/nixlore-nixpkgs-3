From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.evdev: 1.0.0 -> 1.1.2
Date: Wed, 24 Oct 2018 17:16:38 +0000
Message-ID: <49051.c432748555@nixpkgs.nixlore.dev>
In-Reply-To: <49051@nixpkgs.nixlore.dev>
References: <49051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49051#issuecomment-432748555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49051&attempt_id=346dc930-a027-4935-8fd7-dd94aaba2a3b)

Attempted: python36Packages.evdev

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2
shrinking /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2/lib/python3.6/site-packages/evdev/_ecodes.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2/lib/python3.6/site-packages/evdev/_uinput.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2/lib/python3.6/site-packages/evdev/_input.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2/lib
patching script interpreter paths in /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2
checking for references to /build in /nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2...
/nix/store/sv20wz989hpilbjmbv6fnqjws51bpm8s-python3.6-evdev-1.1.2
```
