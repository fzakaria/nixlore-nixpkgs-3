From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1653 -> 1685
Date: Thu, 03 May 2018 17:32:09 +0000
Message-ID: <39935.c386374630@nixpkgs.nixlore.dev>
In-Reply-To: <39935@nixpkgs.nixlore.dev>
References: <39935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39935#issuecomment-386374630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39935&attempt_id=7a49b3f6-62ac-4081-aff7-521bf2b6e2a5)

Attempted: jwm

Partial log (click to expand)
```
install -d -m 0755 /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/etc
install -m 644 example.jwmrc /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/etc/system.jwmrc
install -d -m 0755 /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/share/man/man1
install -m 644 jwm.1 /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/share/man/man1/jwm.1
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685/bin
patching script interpreter paths in /nix/store/j1pda1c36mxyz2xzw0a83250jrqvjkbz-jwm-1685
```
