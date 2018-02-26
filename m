From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envconsul: 0.6.2 -> 0.7.3
Date: Mon, 26 Feb 2018 08:28:50 +0000
Message-ID: <35632.c368424536@nixpkgs.nixlore.dev>
In-Reply-To: <35632@nixpkgs.nixlore.dev>
References: <35632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35632#issuecomment-368424536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35632&attempt_id=58e0543f-a69c-41b4-8399-1592fa088945)

Partial log (click to expand)
```
shrinking /nix/store/djrl8w6b7ww5mk60grn239ahjmf5v0jb-envconsul-0.7.3-bin/bin/envconsul
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/djrl8w6b7ww5mk60grn239ahjmf5v0jb-envconsul-0.7.3-bin/bin 
patching script interpreter paths in /nix/store/djrl8w6b7ww5mk60grn239ahjmf5v0jb-envconsul-0.7.3-bin
checking for references to /tmp/nix-build-envconsul-0.7.3.drv-0 in /nix/store/djrl8w6b7ww5mk60grn239ahjmf5v0jb-envconsul-0.7.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wrv9g7k9zj227gndh8vvg19ddnwsn8mv-envconsul-0.7.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wrv9g7k9zj227gndh8vvg19ddnwsn8mv-envconsul-0.7.3
checking for references to /tmp/nix-build-envconsul-0.7.3.drv-0 in /nix/store/wrv9g7k9zj227gndh8vvg19ddnwsn8mv-envconsul-0.7.3...
/nix/store/djrl8w6b7ww5mk60grn239ahjmf5v0jb-envconsul-0.7.3-bin
```
