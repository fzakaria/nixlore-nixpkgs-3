From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 11:13:28 +0000
Message-ID: <42324.c399066877@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399066877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=7ba69e9e-f13d-4a3b-bc6c-921fa876f9e7)

Attempted: libselinux, libsepol, pcsclite, volume_key

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p6hl1d6ps38794l5c8bnhlki2ksildcr-volume_key-0.3.10-py
shrinking /nix/store/p6hl1d6ps38794l5c8bnhlki2ksildcr-volume_key-0.3.10-py/lib/python2.7/site-packages/_volume_key.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6hl1d6ps38794l5c8bnhlki2ksildcr-volume_key-0.3.10-py/lib
patching script interpreter paths in /nix/store/p6hl1d6ps38794l5c8bnhlki2ksildcr-volume_key-0.3.10-py
checking for references to /build in /nix/store/p6hl1d6ps38794l5c8bnhlki2ksildcr-volume_key-0.3.10-py...
/nix/store/2vbkkc8giw88w54sajkvv9nqkbm7riz8-libselinux-2.7-bin
/nix/store/d24d56hda2y0s3rv226whq2cs9065f2n-libsepol-2.7-bin
/nix/store/jjqnfp91rrnm43cahvpslgqkfk10llmw-pcsclite-1.8.23-bin
/nix/store/4k6wn9vrd3zv60xgyr20jgxa6xy6kzma-volume_key-0.3.10
```
