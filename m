From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: new release 1.10.0
Date: Thu, 22 Mar 2018 17:30:47 +0000
Message-ID: <37618.c375392122@nixpkgs.nixlore.dev>
In-Reply-To: <37618@nixpkgs.nixlore.dev>
References: <37618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37618#issuecomment-375392122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37618&attempt_id=9691e4e9-2de4-4514-8cb9-82762f93c50d)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5
shrinking /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5/bin/librlp_derive.so
shrinking /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5/bin/parity
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5/bin
patching script interpreter paths in /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5
checking for references to /build in /nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5...
/nix/store/x9z3vg3w458skka82s7shb6q1j6q8kyw-parity-1.9.5
/nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0
```
