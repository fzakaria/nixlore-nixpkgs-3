From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpfan: 2.0.2 -> 2.1.0
Date: Thu, 20 Sep 2018 15:42:16 +0000
Message-ID: <46998.c423231924@nixpkgs.nixlore.dev>
In-Reply-To: <46998@nixpkgs.nixlore.dev>
References: <46998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46998#issuecomment-423231924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46998&attempt_id=dfe6116b-4dcb-4521-aa21-1f94703ded6d)

Attempted: mbpfan

Partial log (click to expand)
```
gcc  -g -lm  src/strmap.o src/main.o src/mbpfan.o src/daemon.o src/settings.o src/minunit.o -lm -o bin/mbpfan
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0
shrinking /nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0/bin/mbpfan
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0/bin
patching script interpreter paths in /nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0
checking for references to /build in /nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0...
/nix/store/w9vjb6qy2mklyy82wpqnij6r0j47kvh1-mbpfan-2.1.0
```
