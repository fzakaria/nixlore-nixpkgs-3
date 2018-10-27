From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 5.3.0 -> 5.4.0
Date: Sat, 27 Oct 2018 11:17:03 +0000
Message-ID: <49239.c433611868@nixpkgs.nixlore.dev>
In-Reply-To: <49239@nixpkgs.nixlore.dev>
References: <49239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49239#issuecomment-433611868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49239&attempt_id=bcd3d6aa-46ac-4170-9dca-38428abc081d)

Attempted: miller

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0
shrinking /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0/bin/mlr
gzipping man pages under /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0/bin
patching script interpreter paths in /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0
checking for references to /build in /nix/store/1cf7s8v645sszz7rb0sc96jbsdzhpkv8-miller-5.4.0...
```
