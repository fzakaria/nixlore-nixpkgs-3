From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.7.3 -> 2.7.4
Date: Mon, 19 Nov 2018 13:42:25 +0000
Message-ID: <50721.c439896460@nixpkgs.nixlore.dev>
In-Reply-To: <50721@nixpkgs.nixlore.dev>
References: <50721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50721#issuecomment-439896460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50721&attempt_id=17a21d73-ae2c-40cb-9a4c-ab95ad531d9f)

Attempted: knot-dns

Partial log (click to expand)
```
shrinking /nix/store/b0xl77lblhz95x09apnlbz4hn1gy1ikg-knot-dns-2.7.4/lib/libzscanner.so.2.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b0xl77lblhz95x09apnlbz4hn1gy1ikg-knot-dns-2.7.4/lib
patching script interpreter paths in /nix/store/b0xl77lblhz95x09apnlbz4hn1gy1ikg-knot-dns-2.7.4
checking for references to /build in /nix/store/b0xl77lblhz95x09apnlbz4hn1gy1ikg-knot-dns-2.7.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/32nydbdkh6hnic82nl01azigl71g5gca-knot-dns-2.7.4-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/32nydbdkh6hnic82nl01azigl71g5gca-knot-dns-2.7.4-dev/lib
patching script interpreter paths in /nix/store/32nydbdkh6hnic82nl01azigl71g5gca-knot-dns-2.7.4-dev
checking for references to /build in /nix/store/32nydbdkh6hnic82nl01azigl71g5gca-knot-dns-2.7.4-dev...
```
