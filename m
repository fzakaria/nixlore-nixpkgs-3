From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.926 -> 4.002
Date: Thu, 20 Sep 2018 09:52:22 +0000
Message-ID: <46946.c423119224@nixpkgs.nixlore.dev>
In-Reply-To: <46946@nixpkgs.nixlore.dev>
References: <46946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46946#issuecomment-423119224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46946&attempt_id=795e4902-e4fb-450e-9f47-51fea2e1703b)

Attempted: verilator

Partial log (click to expand)
```

post-installation fixup
gzipping man pages under /nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002/bin
patching script interpreter paths in /nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002
/nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/xcjjl6jr9zpb769m13mf5hisr177silg-verilator-4.002
```
