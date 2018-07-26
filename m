From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Thu, 26 Jul 2018 20:55:59 +0000
Message-ID: <44137.c408232401@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408232401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=79410f15-fff3-4c1e-b8af-f50f84cd0f75)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/include/git2/types.h
-- Installing: /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/include/git2/version.h
-- Installing: /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/include/git2/worktree.h
-- Installing: /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/include/git2.h
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/lib
patching script interpreter paths in /nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3
/nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3/lib/libgit2.0.27.3.dylib: fixing dylib
/nix/store/790if9sn526kv9r9nq2n1zk8dwi693cf-libgit2-0.27.3
```
