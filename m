From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Sun, 22 Jul 2018 21:05:57 +0000
Message-ID: <43973.c406896691@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-406896691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=cfa6a85a-38b4-4987-bb57-297c236ff491)

Attempted: tesseract

Partial log (click to expand)
```
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrp0f7lqkb9d49hp7rf1zjkjipj1w5sr-tesseract-3.05.00-dev/lib
patching script interpreter paths in /nix/store/xrp0f7lqkb9d49hp7rf1zjkjipj1w5sr-tesseract-3.05.00-dev
checking for references to /build in /nix/store/xrp0f7lqkb9d49hp7rf1zjkjipj1w5sr-tesseract-3.05.00-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s6rqm76lh0ccmarcjxc1d86k3kij0jg5-tesseract-3.05.00-man
gzipping man pages under /nix/store/s6rqm76lh0ccmarcjxc1d86k3kij0jg5-tesseract-3.05.00-man/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s6rqm76lh0ccmarcjxc1d86k3kij0jg5-tesseract-3.05.00-man
checking for references to /build in /nix/store/s6rqm76lh0ccmarcjxc1d86k3kij0jg5-tesseract-3.05.00-man...
/nix/store/jiqzzrddbaksqrlllfnahfnqabkx0y8b-tesseract-3.05.00-bin
```
