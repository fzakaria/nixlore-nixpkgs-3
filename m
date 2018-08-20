From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: replace more ip commands
Date: Mon, 20 Aug 2018 14:53:27 +0000
Message-ID: <45383.c414344718@nixpkgs.nixlore.dev>
In-Reply-To: <45383@nixpkgs.nixlore.dev>
References: <45383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45383#issuecomment-414344718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45383&attempt_id=14489add-a524-44c6-a0ca-f37dba751eb0)

Attempted: zerotierone

Partial log (click to expand)
```
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/518h08y1lzgn5kzxcn6axgn4h48h0rx7-zerotierone-1.2.12/bin
patching script interpreter paths in /nix/store/518h08y1lzgn5kzxcn6axgn4h48h0rx7-zerotierone-1.2.12
checking for references to /build in /nix/store/518h08y1lzgn5kzxcn6axgn4h48h0rx7-zerotierone-1.2.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/vhyv41dnvia4rwfvxa4pwplwrm6kw0rp-zerotierone-1.2.12-man
gzipping man pages under /nix/store/vhyv41dnvia4rwfvxa4pwplwrm6kw0rp-zerotierone-1.2.12-man/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vhyv41dnvia4rwfvxa4pwplwrm6kw0rp-zerotierone-1.2.12-man
checking for references to /build in /nix/store/vhyv41dnvia4rwfvxa4pwplwrm6kw0rp-zerotierone-1.2.12-man...
/nix/store/518h08y1lzgn5kzxcn6axgn4h48h0rx7-zerotierone-1.2.12
```
