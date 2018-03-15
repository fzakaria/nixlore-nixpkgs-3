From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xe: 0.6.1 -> 0.11
Date: Thu, 15 Mar 2018 20:29:56 +0000
Message-ID: <37144.c373512688@nixpkgs.nixlore.dev>
In-Reply-To: <37144@nixpkgs.nixlore.dev>
References: <37144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37144#issuecomment-373512688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37144&attempt_id=9d228b1e-06c4-4263-874e-b1ee7b896d10)

Attempted: xe

Partial log (click to expand)
```
install -m0644 _xe /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11
shrinking /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11/bin/xe
gzipping man pages under /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11/bin
patching script interpreter paths in /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11
checking for references to /build in /nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11...
/nix/store/bzq5cy2ify011bnjffx3z3y5v5zxshml-xe-0.11
```
