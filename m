From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: make cross-compile on windows
Date: Thu, 22 Nov 2018 21:46:42 +0000
Message-ID: <50928.c441124363@nixpkgs.nixlore.dev>
In-Reply-To: <50928@nixpkgs.nixlore.dev>
References: <50928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50928#issuecomment-441124363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50928&attempt_id=0e5ab540-fbd5-4033-80c8-4bd5b3030e34)

Attempted: direnv, go_1_11

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/20smh811vqvjyi7mz4pg5d5y6hm447nj-direnv-2.18.1-bin/bin
patching script interpreter paths in /nix/store/20smh811vqvjyi7mz4pg5d5y6hm447nj-direnv-2.18.1-bin
checking for references to /build/ in /nix/store/20smh811vqvjyi7mz4pg5d5y6hm447nj-direnv-2.18.1-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/c3c0lhw3zr636dna6g2jrf22ya6wsvbd-direnv-2.18.1
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c3c0lhw3zr636dna6g2jrf22ya6wsvbd-direnv-2.18.1
checking for references to /build/ in /nix/store/c3c0lhw3zr636dna6g2jrf22ya6wsvbd-direnv-2.18.1...
/nix/store/20smh811vqvjyi7mz4pg5d5y6hm447nj-direnv-2.18.1-bin
/nix/store/xkbjgmigkpzdmwv84y20cwpipvzlp5ih-go-1.11.2
```
