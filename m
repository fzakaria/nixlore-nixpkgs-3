From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Wed, 07 Feb 2018 02:00:40 +0000
Message-ID: <34646.c363630648@nixpkgs.nixlore.dev>
In-Reply-To: <34646@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#issuecomment-363630648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34646&attempt_id=c1b9881e-a89f-4ec5-bb3a-fc4064208972)

Partial log (click to expand)
```
system search path.
Registering library for hledger-1.5..
post-installation fixup
gzipping man pages under /nix/store/k81k88yz2mml9lq4ij1mrw9aqdhg1r13-hledger-1.5/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k81k88yz2mml9lq4ij1mrw9aqdhg1r13-hledger-1.5/lib  /nix/store/k81k88yz2mml9lq4ij1mrw9aqdhg1r13-hledger-1.5/bin
patching script interpreter paths in /nix/store/k81k88yz2mml9lq4ij1mrw9aqdhg1r13-hledger-1.5
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4rwwx9hfrymwvr558k7kl0cy19snmph9-hledger-1.5-data
/nix/store/k81k88yz2mml9lq4ij1mrw9aqdhg1r13-hledger-1.5
```
