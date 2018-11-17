From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6.1pre2622_f10999a -> 1.6.1pre2706_d5ad09c
Date: Sat, 17 Nov 2018 21:38:19 +0000
Message-ID: <50525.c439649464@nixpkgs.nixlore.dev>
In-Reply-To: <50525@nixpkgs.nixlore.dev>
References: <50525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50525#issuecomment-439649464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50525&attempt_id=6f5a9134-e393-413f-8ec9-5e549e36288a)

Attempted: nixopsUnstable

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c
gzipping man pages under /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c
stripping (with command strip and flags -S) in /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c/lib  /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c/bin
patching script interpreter paths in /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c
/nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c/share/nix/nixops/generate-ec2-properties.py: interpreter directive changed from " /usr/bin/env python2" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c...
wrapping `/nix/store/46i9x2rym21h6k78lw5xb5vg82djjnay-nixops-1.6.1pre2706_d5ad09c/bin/.nixops-wrapped'...
```
