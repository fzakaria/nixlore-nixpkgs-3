From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solvespace: 2.3-20170808 -> 2.3-20180906
Date: Sat, 06 Oct 2018 15:23:37 +0000
Message-ID: <47971.c427582423@nixpkgs.nixlore.dev>
In-Reply-To: <47971@nixpkgs.nixlore.dev>
References: <47971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47971#issuecomment-427582423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47971&attempt_id=0244ea7e-7832-4844-b1a0-ef5f3b16ec6e)

Attempted: solvespace

Partial log (click to expand)
```
Wrapping program /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/bin/solvespace
shrinking RPATHs of ELF executables and libraries in /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906
shrinking /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/bin/.solvespace-wrapped
shrinking /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/bin/.solvespace-cli-wrapped
shrinking /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/lib/libslvs.so.3.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/lib  /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906/bin
patching script interpreter paths in /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906
checking for references to /build in /nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906...
/nix/store/r278m46mis6aazswpjil2789qr5cmjvm-solvespace-2.3-20180906
```
