From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1 -> 9.12.1-P2
Date: Mon, 21 May 2018 04:11:21 +0000
Message-ID: <40867.c390548275@nixpkgs.nixlore.dev>
In-Reply-To: <40867@nixpkgs.nixlore.dev>
References: <40867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40867#issuecomment-390548275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40867&attempt_id=87ae771b-60a0-4d73-a46f-4437b199c592)

Attempted: bind

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/59cbs4g6217k735drkjn1b2lnj2rw7zd-bind-9.12.1-P2-dnsutils/bin
patching script interpreter paths in /nix/store/59cbs4g6217k735drkjn1b2lnj2rw7zd-bind-9.12.1-P2-dnsutils
checking for references to /build in /nix/store/59cbs4g6217k735drkjn1b2lnj2rw7zd-bind-9.12.1-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/gz5kkmif9jjsgkx33z165x9yyxnjv0w7-bind-9.12.1-P2-host
shrinking /nix/store/gz5kkmif9jjsgkx33z165x9yyxnjv0w7-bind-9.12.1-P2-host/bin/host
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz5kkmif9jjsgkx33z165x9yyxnjv0w7-bind-9.12.1-P2-host/bin
patching script interpreter paths in /nix/store/gz5kkmif9jjsgkx33z165x9yyxnjv0w7-bind-9.12.1-P2-host
checking for references to /build in /nix/store/gz5kkmif9jjsgkx33z165x9yyxnjv0w7-bind-9.12.1-P2-host...
```
