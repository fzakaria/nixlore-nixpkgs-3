From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: new release 1.10.0
Date: Thu, 22 Mar 2018 13:06:22 +0000
Message-ID: <37618.c375298131@nixpkgs.nixlore.dev>
In-Reply-To: <37618@nixpkgs.nixlore.dev>
References: <37618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37618#issuecomment-375298131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37618&attempt_id=74765fd1-ecbb-4b35-9c85-c5c7e4b69fb9)

Attempted: parity, parity-beta

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0
shrinking /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0/bin/librlp_derive.so
shrinking /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0/bin/parity
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0/bin
patching script interpreter paths in /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0
checking for references to /build in /nix/store/apij4x8h58m5874b7vrb9a4xfrwws3jh-parity-1.10.0...
error: build of '/nix/store/zv0qhmlikidq293y60sv3bxvya208dba-parity-1.9.5.drv' failed
```
