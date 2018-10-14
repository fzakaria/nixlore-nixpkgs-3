From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbc: 1.3 -> 1.4
Date: Sun, 14 Oct 2018 01:59:13 +0000
Message-ID: <48361.c429589882@nixpkgs.nixlore.dev>
In-Reply-To: <48361@nixpkgs.nixlore.dev>
References: <48361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48361#issuecomment-429589882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48361&attempt_id=1fe75af5-0282-476d-943f-375154452630)

Attempted: sbc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4
shrinking /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/bin/sbcdec
shrinking /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/bin/sbcenc
shrinking /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/bin/sbcinfo
shrinking /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/lib/libsbc.so.1.2.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/lib  /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4/bin
patching script interpreter paths in /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4
checking for references to /build in /nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4...
/nix/store/5if0xwfig7059gafnkkv5g1ips0hbll9-sbc-1.4
```
