From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: init at 0.0.1
Date: Mon, 09 Apr 2018 16:48:38 +0000
Message-ID: <38021.c379818577@nixpkgs.nixlore.dev>
In-Reply-To: <38021@nixpkgs.nixlore.dev>
References: <38021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38021#issuecomment-379818577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38021&attempt_id=6710306e-0b7b-4131-94fb-67c55e02bb63)

Attempted: krakenx

Partial log (click to expand)
```
Successfully installed krakenx-0.0.1
/build/krakenx-0.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1/lib  /nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1/bin
patching script interpreter paths in /nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1
checking for references to /build in /nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1...
wrapping `/nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1/bin/colctl'...
/nix/store/jr56i7bhnxgjnfq6b89kz721hd6m6g6r-krakenx-0.0.1
```
