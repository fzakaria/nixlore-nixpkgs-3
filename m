From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 1.0.0 -> 1.1.0
Date: Thu, 08 Nov 2018 16:16:46 +0000
Message-ID: <49914.c437055273@nixpkgs.nixlore.dev>
In-Reply-To: <49914@nixpkgs.nixlore.dev>
References: <49914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49914#issuecomment-437055273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49914&attempt_id=e6efe291-4e34-4f05-b98c-19dad82d70af)

Attempted: yank

Partial log (click to expand)
```
install -m 0644 yank.1 /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0
shrinking /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0/bin/yank
gzipping man pages under /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0/bin
patching script interpreter paths in /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0
checking for references to /build in /nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0...
/nix/store/s4lzjz3n30qki4k8ji6pjklh51cdcp3j-yank-1.1.0
```
