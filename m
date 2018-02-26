From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Mon, 26 Feb 2018 15:51:56 +0000
Message-ID: <35675.c368548173@nixpkgs.nixlore.dev>
In-Reply-To: <35675@nixpkgs.nixlore.dev>
References: <35675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35675#issuecomment-368548173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35675&attempt_id=52d5162c-4973-41b4-9b01-9a8f591f36da)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03
shrinking /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03/bin/ndisasm
shrinking /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03/bin/nasm
gzipping man pages under /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03/bin 
patching script interpreter paths in /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03
checking for references to /tmp/nix-build-nasm-2.13.03.drv-0 in /nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03...
/nix/store/4yw2d2y3aak6pivm6i9283k9r1yhcg97-nasm-2.13.03
```
