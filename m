From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Tue, 12 Jun 2018 10:10:50 +0000
Message-ID: <41840.c396538507@nixpkgs.nixlore.dev>
In-Reply-To: <41840@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#issuecomment-396538507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41840&attempt_id=cb11221e-4320-4604-993c-9dd7b6e37784)

Attempted: gshogi

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1/bin/gshogi
shrinking RPATHs of ELF executables and libraries in /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1
shrinking /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1/lib/python3.6/site-packages/gshogi/engine.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1/lib  /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1/bin
patching script interpreter paths in /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1
checking for references to /build in /nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1...
wrapping `/nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1/bin/.gshogi-wrapped'...
/nix/store/bsvhn9ar92ansal0g8bbj56nrwgvl19x-gshogi-0.5.1
```
