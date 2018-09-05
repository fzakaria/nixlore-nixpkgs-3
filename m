From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 05 Sep 2018 09:14:45 +0000
Message-ID: <45670.c418659246@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-418659246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=2054a90f-0835-4d6e-b72f-6fcc8d135936)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/riwgh8ggzqsfvdzgrdhcq66zz5lfj8v2-kubernetes-1.11.2/bin
patching script interpreter paths in /nix/store/riwgh8ggzqsfvdzgrdhcq66zz5lfj8v2-kubernetes-1.11.2
gzipping man pages under /nix/store/hfjh3sbhlgnvk56agyp0jzam0mpnp3i1-kubernetes-1.11.2-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hfjh3sbhlgnvk56agyp0jzam0mpnp3i1-kubernetes-1.11.2-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f6l49kjkylj98j3szbmka0sz8cvbh2c-kubernetes-1.11.2-pause/bin
patching script interpreter paths in /nix/store/2f6l49kjkylj98j3szbmka0sz8cvbh2c-kubernetes-1.11.2-pause
/nix/store/riwgh8ggzqsfvdzgrdhcq66zz5lfj8v2-kubernetes-1.11.2
```
