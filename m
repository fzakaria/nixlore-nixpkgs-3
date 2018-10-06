From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Sat, 06 Oct 2018 03:52:13 +0000
Message-ID: <46131.c427543326@nixpkgs.nixlore.dev>
In-Reply-To: <46131@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#issuecomment-427543326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46131&attempt_id=0fdf4525-2fb3-4f54-9209-0edd788846b5)

Attempted: shorewall

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/5ra5hgwjrc9cf0msy2myd5l3gb9ccpma-shorewall-core-5.2.0.5.tar.bz2
source root is shorewall-core-5.2.0.5
setting SOURCE_DATE_EPOCH to timestamp 1533490384 of file shorewall-core-5.2.0.5/manpages/shorewall.xml
patching sources
configuring
/nix/store/2hjlb5wim3ghl2p1r65bb49y06ckd3g1-stdenv-linux/setup: ./configure: /bin/bash: bad interpreter: No such file or directory
builder for '/nix/store/vw5282vm3c3jm70da4n3294lqfhaxdpr-shorewall-core-5.2.0.5.drv' failed with exit code 126
cannot build derivation '/nix/store/fxv69gxbxrfrp2nvmlnzrqhrxnmbaly8-shorewall-5.2.0.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fxv69gxbxrfrp2nvmlnzrqhrxnmbaly8-shorewall-5.2.0.5.drv' failed
```
