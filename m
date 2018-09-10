From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RPostgres: fix configure paths and includes
Date: Mon, 10 Sep 2018 03:19:58 +0000
Message-ID: <46445.c419776223@nixpkgs.nixlore.dev>
In-Reply-To: <46445@nixpkgs.nixlore.dev>
References: <46445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46445#issuecomment-419776223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46445&attempt_id=ff412fd4-0e1b-46f8-ac8e-1f9e6b580694)

Attempted: rPackages.RPostgres

Partial log (click to expand)
```
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
** building package indices
** testing if installed package can be loaded
* DONE (RPostgres)
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kxclb1z5s9xrwc1jyq649zwyvgxqx7n3-r-RPostgres-1.1.1
/nix/store/kxclb1z5s9xrwc1jyq649zwyvgxqx7n3-r-RPostgres-1.1.1
```
