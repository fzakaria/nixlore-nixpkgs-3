From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hebcal: 4.13 -> 4.14
Date: Fri, 07 Sep 2018 03:09:48 +0000
Message-ID: <46269.c419308265@nixpkgs.nixlore.dev>
In-Reply-To: <46269@nixpkgs.nixlore.dev>
References: <46269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46269#issuecomment-419308265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46269&attempt_id=252c3ca6-793d-4af2-9d14-40dde43ded04)

Attempted: hebcal

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14
shrinking /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14/bin/hebcal
gzipping man pages under /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14/bin
patching script interpreter paths in /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14
checking for references to /build in /nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14...
/nix/store/kpf1s2f01hf65d8py24y3yrhxws9qfgb-hebcal-4.14
```
