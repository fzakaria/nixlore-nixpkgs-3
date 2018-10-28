From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: re-enable GOCACHE
Date: Sun, 28 Oct 2018 14:10:05 +0000
Message-ID: <49346.c433708706@nixpkgs.nixlore.dev>
In-Reply-To: <49346@nixpkgs.nixlore.dev>
References: <49346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49346#issuecomment-433708706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49346&attempt_id=5126d91b-819b-48a4-af48-520184e11f79)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ff5kdlf0q8024wygsn7gq6iqjf7hkmpg-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/ff5kdlf0q8024wygsn7gq6iqjf7hkmpg-direnv-2.17.0-bin
checking for references to /build in /nix/store/ff5kdlf0q8024wygsn7gq6iqjf7hkmpg-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/qkzch66cpz4zb9y0wvcilj1y2gm9yss7-direnv-2.17.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qkzch66cpz4zb9y0wvcilj1y2gm9yss7-direnv-2.17.0
checking for references to /build in /nix/store/qkzch66cpz4zb9y0wvcilj1y2gm9yss7-direnv-2.17.0...
/nix/store/ff5kdlf0q8024wygsn7gq6iqjf7hkmpg-direnv-2.17.0-bin
```
