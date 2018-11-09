From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libestr: 0.1.10 -> 0.1.11
Date: Fri, 09 Nov 2018 22:01:47 +0000
Message-ID: <50074.c437508710@nixpkgs.nixlore.dev>
In-Reply-To: <50074@nixpkgs.nixlore.dev>
References: <50074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50074#issuecomment-437508710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50074&attempt_id=77717c17-7870-400d-b2d8-ba106f8d755c)

Attempted: libestr

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libestr-0.1.11'
make[1]: Leaving directory '/build/libestr-0.1.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11
shrinking /nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11/lib/libestr.so.0.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11/lib
patching script interpreter paths in /nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11
checking for references to /build in /nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11...
/nix/store/4gfr63jvwp4a97pyvqy3w1hg4gmkivin-libestr-0.1.11
```
