From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.11.10 -> 2.0.8; parity-beta: 2.0.3 -> 2.1.3
Date: Thu, 18 Oct 2018 12:40:25 +0000
Message-ID: <48659.c430992909@nixpkgs.nixlore.dev>
In-Reply-To: <48659@nixpkgs.nixlore.dev>
References: <48659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48659#issuecomment-430992909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48659&attempt_id=8de8120b-43be-425e-9414-ddd140bf702e)

Attempted: parity

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 16m 19s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8
shrinking /nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8/bin/parity
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8/bin
patching script interpreter paths in /nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8
checking for references to /build in /nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8...
/nix/store/bzxhv0715k0y8x88bincb1843mmkmli9-parity-2.0.8
```
