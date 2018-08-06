From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: symlink propagated docs
Date: Mon, 06 Aug 2018 19:31:38 +0000
Message-ID: <44558.c410826440@nixpkgs.nixlore.dev>
In-Reply-To: <44558@nixpkgs.nixlore.dev>
References: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558#issuecomment-410826440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44558&attempt_id=c3eef435-e289-47f3-b5e2-ce6127281338)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/gv2ra3dw23zjlfpwrclb5wvb2p7cslkm-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/md9qmq656haf58kh7ij9y87hc3v3sd09-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f9r4jjmgqv4zdbj5b7qw910ar9d3hqga-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yw0wary5dasb6ngkbl095ghwhzdh9bj1-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/700cqzc1qr6yyq0244nwvmj88ncj7mjm-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pq35ylz9iad5c43hknqnmbc42vvb5pni-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/15rvbc8na9c9w8424flf2ibka9a014fb-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pyfqdcc1l0bf5a89a1gvb7rsxidlp6dj-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1l3hrcfnl937gsdhh884lh5dzhzvmzgq-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/1l3hrcfnl937gsdhh884lh5dzhzvmzgq-stdenv-linux.drv' failed
```
