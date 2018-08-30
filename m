From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.924 -> 3.926
Date: Thu, 30 Aug 2018 17:13:47 +0000
Message-ID: <45797.c417396661@nixpkgs.nixlore.dev>
In-Reply-To: <45797@nixpkgs.nixlore.dev>
References: <45797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45797#issuecomment-417396661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45797&attempt_id=eee69709-9419-4b66-8e73-285f7a8d87e2)

Attempted: verilator

Partial log (click to expand)
```

post-installation fixup
gzipping man pages under /nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926/bin
patching script interpreter paths in /nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926
/nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/lx7rl43vx4kspnnbnn26bg053mbjg3sq-verilator-3.926
```
