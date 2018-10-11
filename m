From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] libdrm: 2.4.94 -> 2.4.95, use meson
Date: Thu, 11 Oct 2018 18:09:38 +0000
Message-ID: <48218.c429061544@nixpkgs.nixlore.dev>
In-Reply-To: <48218@nixpkgs.nixlore.dev>
References: <48218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48218#issuecomment-429061544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48218&attempt_id=a513d73c-cfb2-4435-a782-03fffbcf37ad)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/vbltest
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/modetest
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/modeprint
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/kmstest
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/proptest
shrinking /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin/kms-steal-crtc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin/bin
patching script interpreter paths in /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin
checking for references to /build in /nix/store/4zfqa0b26a41msjybv6bbm7n2jai06f1-libdrm-2.4.95-bin...
```
