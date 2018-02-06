From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lwan: init -> 0.1
Date: Tue, 06 Feb 2018 21:19:04 +0000
Message-ID: <32579.c363567859@nixpkgs.nixlore.dev>
In-Reply-To: <32579@nixpkgs.nixlore.dev>
References: <32579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32579#issuecomment-363567859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.32579&attempt_id=a58734a9-3247-41aa-8651-f24fb791b31f)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1
shrinking /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/bin/lwan
shrinking /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/lib64/liblwan.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/lib  /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/lib64  /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/bin 
patching script interpreter paths in /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1
checking for references to /tmp/nix-build-lwan-0.1.drv-0 in /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1...
moving /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/lib64/* to /nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1/lib
/nix/store/g2a9rhpghjbkp5bfyycv8bsv75mlp65l-lwan-0.1
```
