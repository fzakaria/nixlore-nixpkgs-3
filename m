From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 10:43:32 +0000
Message-ID: <42520.c399747012@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399747012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=e4d12051-79b7-41df-ae05-f134cb5a8a1a)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wr2iqr0isxsa1sslm7ch5crlbp1nqzw-kubernetes-1.9.8/bin
patching script interpreter paths in /nix/store/3wr2iqr0isxsa1sslm7ch5crlbp1nqzw-kubernetes-1.9.8
gzipping man pages under /nix/store/06nacvslwrpbm14ixqjxbv5rd9k9s1qv-kubernetes-1.9.8-man/share/man/
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/06nacvslwrpbm14ixqjxbv5rd9k9s1qv-kubernetes-1.9.8-man
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4w7x3vlahdwy9p9ra4qcdbblq6bb9vy-kubernetes-1.9.8-pause/bin
patching script interpreter paths in /nix/store/m4w7x3vlahdwy9p9ra4qcdbblq6bb9vy-kubernetes-1.9.8-pause
/nix/store/3wr2iqr0isxsa1sslm7ch5crlbp1nqzw-kubernetes-1.9.8
```
