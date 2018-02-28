From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 5.2.3 -> 6.0.1
Date: Wed, 28 Feb 2018 03:17:52 +0000
Message-ID: <35969.c369108016@nixpkgs.nixlore.dev>
In-Reply-To: <35969@nixpkgs.nixlore.dev>
References: <35969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35969#issuecomment-369108016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35969&attempt_id=176c8676-f10c-44db-a16f-10b75431fa42)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4w2v9pp99d1g67qnjymwksh8xl78yim-pmd-6.0.1/lib  /nix/store/v4w2v9pp99d1g67qnjymwksh8xl78yim-pmd-6.0.1/bin
patching script interpreter paths in /nix/store/v4w2v9pp99d1g67qnjymwksh8xl78yim-pmd-6.0.1
/nix/store/v4w2v9pp99d1g67qnjymwksh8xl78yim-pmd-6.0.1/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/v4w2v9pp99d1g67qnjymwksh8xl78yim-pmd-6.0.1
```
