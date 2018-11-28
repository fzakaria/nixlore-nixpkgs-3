From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-reparent: init at 2018-11-27
Date: Wed, 28 Nov 2018 02:55:38 +0000
Message-ID: <51157.c442300451@nixpkgs.nixlore.dev>
In-Reply-To: <51157@nixpkgs.nixlore.dev>
References: <51157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51157#issuecomment-442300451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51157&attempt_id=82cd08de-9cfe-4e8d-85ef-a82baa3467a7)

Attempted: gitAndTools.git-reparent

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7a5kc0rdyldagqrnys8ww25mrnfl1c4-git-reparent-2017-09-03/bin
patching script interpreter paths in /nix/store/w7a5kc0rdyldagqrnys8ww25mrnfl1c4-git-reparent-2017-09-03
/nix/store/w7a5kc0rdyldagqrnys8ww25mrnfl1c4-git-reparent-2017-09-03/bin/git-reparent: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/w7a5kc0rdyldagqrnys8ww25mrnfl1c4-git-reparent-2017-09-03
```
