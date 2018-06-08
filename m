From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Fri, 08 Jun 2018 11:16:14 +0000
Message-ID: <41674.c395730587@nixpkgs.nixlore.dev>
In-Reply-To: <41674@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#issuecomment-395730587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41674&attempt_id=b1c449eb-9f52-4b93-9bd1-0492b6f7656f)

Attempted: loadwatch

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1
shrinking /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1/bin/lw-ctl
shrinking /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1/bin/loadwatch
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1/bin
patching script interpreter paths in /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1
checking for references to /build in /nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1...
/nix/store/6md9qjcv89s1f87lbspmw8x95wxydj6q-loadwatch-1.1
```
