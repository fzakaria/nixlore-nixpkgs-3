From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: cleanup expression
Date: Mon, 23 Apr 2018 00:11:21 +0000
Message-ID: <39351.c383423235@nixpkgs.nixlore.dev>
In-Reply-To: <39351@nixpkgs.nixlore.dev>
References: <39351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39351#issuecomment-383423235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39351&attempt_id=82796987-5325-4d42-b65f-9c73527aaf9b)

Attempted: calc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6
shrinking /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/bin/calc
shrinking /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/lib/libcalc.so.2.12.6.6
shrinking /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/lib/libcustcalc.so.2.12.6.6
gzipping man pages under /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/lib  /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6/bin
patching script interpreter paths in /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6
checking for references to /build in /nix/store/4slh6nmj883sgw1ydqbq7fwdqn0yr7ka-calc-2.12.6.6...
```
