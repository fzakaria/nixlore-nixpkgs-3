From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.34 -> 0.35
Date: Fri, 16 Feb 2018 13:59:30 +0000
Message-ID: <35038.c366242316@nixpkgs.nixlore.dev>
In-Reply-To: <35038@nixpkgs.nixlore.dev>
References: <35038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35038#issuecomment-366242316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35038&attempt_id=23c4bd04-87bd-4c04-aef9-d7d6bdb53825)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35/lib  /nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35/bin
patching script interpreter paths in /nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35
/nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35...
/nix/store/a3jirig505scnnhi27jmvqi3p04igkai-spectre-meltdown-checker-0.35
```
