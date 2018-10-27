From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.8.3 -> 1.8.4
Date: Sat, 27 Oct 2018 14:41:04 +0000
Message-ID: <49268.c433626384@nixpkgs.nixlore.dev>
In-Reply-To: <49268@nixpkgs.nixlore.dev>
References: <49268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49268#issuecomment-433626384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49268&attempt_id=33ba9c7c-03c9-454e-b2bb-fa7b34e858fc)

Attempted: libupnp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4
shrinking /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4/lib/libixml.so.10.0.1
shrinking /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4/lib/libupnp.so.13.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4
checking for references to /build in /nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4...
/nix/store/sgfh37h912vdcfx46yc0s96cks5an26i-libupnp-1.8.4
```
