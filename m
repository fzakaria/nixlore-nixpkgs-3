From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 1.0.0 -> 1.1.0
Date: Thu, 08 Nov 2018 16:16:41 +0000
Message-ID: <49914.c437055230@nixpkgs.nixlore.dev>
In-Reply-To: <49914@nixpkgs.nixlore.dev>
References: <49914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49914#issuecomment-437055230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49914&attempt_id=655c6297-c96a-4156-9685-7554e4ab6ed5)

Attempted: yank

Partial log (click to expand)
```
install -m 0644 yank.1 /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0
shrinking /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0/bin/yank
gzipping man pages under /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0/bin
patching script interpreter paths in /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0
checking for references to /build in /nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0...
/nix/store/xzax9l9kyx57lxcxabqn4h2crg6mlh8d-yank-1.1.0
```
