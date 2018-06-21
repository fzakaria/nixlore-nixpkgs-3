From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lastpass-cli: 1.2.2 -> 1.3.1 (18.03)
Date: Thu, 21 Jun 2018 09:20:13 +0000
Message-ID: <42316.c399035191@nixpkgs.nixlore.dev>
In-Reply-To: <42316@nixpkgs.nixlore.dev>
References: <42316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42316#issuecomment-399035191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42316&attempt_id=18955428-765e-4a03-b320-fa1bd051b7a4)

Attempted: lastpass-cli

Partial log (click to expand)
```
[100%] Built target install-doc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1
shrinking /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1/bin/lpass
gzipping man pages under /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1/bin
patching script interpreter paths in /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1
checking for references to /build in /nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1...
/nix/store/kdy0xxn0kd7xz8bfa75h5lvbcmg4kqhr-lastpass-cli-1.3.1
```
