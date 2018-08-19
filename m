From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-jqr: fix build
Date: Sun, 19 Aug 2018 22:06:46 +0000
Message-ID: <45333.c414159353@nixpkgs.nixlore.dev>
In-Reply-To: <45333@nixpkgs.nixlore.dev>
References: <45333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45333#issuecomment-414159353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45333&attempt_id=5050ecb0-e6f8-4db2-8eff-0f40a46d18e9)

Attempted: rPackages.jqr

Partial log (click to expand)
```
** help
*** installing help indices
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (jqr)
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/iiiy1x8baipyfhpz3z0cwfr5gfxc62cr-r-jqr-1.0.0
/nix/store/iiiy1x8baipyfhpz3z0cwfr5gfxc62cr-r-jqr-1.0.0
```
