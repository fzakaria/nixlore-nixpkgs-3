From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.2 -> 1.10.3
Date: Thu, 14 Jun 2018 21:16:27 +0000
Message-ID: <42018.c397441032@nixpkgs.nixlore.dev>
In-Reply-To: <42018@nixpkgs.nixlore.dev>
References: <42018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42018#issuecomment-397441032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42018&attempt_id=0d1697cc-d07f-4d44-99b7-aed216e03d91)

Attempted: go

Partial log (click to expand)
```
cannot build derivation '/nix/store/wlyjnzngcfc4ifzwz9ddk7jhz8yl1s4z-python2.7-hg-git-0.8.11.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/41zqpygnf8wv43pz4vn3qbngmc0firj9-Librpcsvc-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wzjb0p2d29x4wmkwfxxywd95skx3qd12-mercurial-4.5.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gf92baqka6b11z51pffw6l6vkyh6jqx5-top-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zadmqq6ydvgr0p63v63bvrm6gxg30dl0-system_cmds-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xv2a033hi32j0a3damrgd40ccqqf9pny-top-1003.1-2008.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nj0ipjsnyg8aximkv0myy1063gs0zlb6-sysctl-1003.1-2008.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4pr8ja3bz1d3xhk7hwfvldfrwaqbflpv-procps-compat-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y5awmdmfb7h5fb1xnzjg7r6a98h9mv52-go-1.10.3.drv': 10 dependencies couldn't be built
error: build of '/nix/store/y5awmdmfb7h5fb1xnzjg7r6a98h9mv52-go-1.10.3.drv' failed
```
