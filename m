From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.3 -> 1.4
Date: Mon, 30 Apr 2018 21:41:30 +0000
Message-ID: <39758.c385537536@nixpkgs.nixlore.dev>
In-Reply-To: <39758@nixpkgs.nixlore.dev>
References: <39758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39758#issuecomment-385537536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39758&attempt_id=2b568f2f-b019-4099-b238-ee94991066f7)

Attempted: lr

Partial log (click to expand)
```
mkdir -p /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/bin /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/share/man/man1 /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/share/zsh/site-functions
install -m0755 lr /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/bin
install -m0644 lr.1 /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/share/man/man1
install -m0644 _lr /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/share/zsh/site-functions
post-installation fixup
gzipping man pages under /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4/bin
patching script interpreter paths in /nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4
/nix/store/mpw4b5wmfwvjjmfb2vjwl30qhbgnhxmw-lr-1.4
```
