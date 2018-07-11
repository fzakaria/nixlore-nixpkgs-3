From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 10:04:46 +0000
Message-ID: <43332.c404115838@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404115838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=75819f0c-82a3-4066-9a52-1bf73d8f8ac3)

Attempted: gvfs

Partial log (click to expand)
```
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-set-attribute: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-info: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-tree: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-ls: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-save: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-cat: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2/bin/gvfs-mount: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2...
/nix/store/12jcyxkpcnaq77j79ygj3rj4aglqpikm-gvfs-1.36.2
```
