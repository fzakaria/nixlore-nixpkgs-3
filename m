From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asunder: 2.9.2 -> 2.9.3
Date: Wed, 11 Apr 2018 10:26:45 +0000
Message-ID: <38750.c380404392@nixpkgs.nixlore.dev>
In-Reply-To: <38750@nixpkgs.nixlore.dev>
References: <38750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38750#issuecomment-380404392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38750&attempt_id=8d3cde83-a1be-42e5-be33-273b2fe3ee4e)

Attempted: asunder

Partial log (click to expand)
```
make[1]: Leaving directory '/build/asunder-2.9.3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3
shrinking /nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3/bin/.asunder-wrapped
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3/bin
patching script interpreter paths in /nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3
checking for references to /build in /nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3...
/nix/store/9fxaryaqz7mldplfv5plqri23kfs8sja-asunder-2.9.3
```
