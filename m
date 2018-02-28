From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcrypt: 1.0.2 -> 1.0.3
Date: Wed, 28 Feb 2018 04:45:42 +0000
Message-ID: <36063.c369120270@nixpkgs.nixlore.dev>
In-Reply-To: <36063@nixpkgs.nixlore.dev>
References: <36063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36063#issuecomment-369120270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36063&attempt_id=43237594-edba-4816-a94b-1df7de91e1d6)

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/fvlpk4vg3wc43isdbz86ghl2dmnbbmq8-transcrypt-1.0.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvlpk4vg3wc43isdbz86ghl2dmnbbmq8-transcrypt-1.0.3/bin
patching script interpreter paths in /nix/store/fvlpk4vg3wc43isdbz86ghl2dmnbbmq8-transcrypt-1.0.3
/nix/store/fvlpk4vg3wc43isdbz86ghl2dmnbbmq8-transcrypt-1.0.3/bin/.transcrypt-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/fvlpk4vg3wc43isdbz86ghl2dmnbbmq8-transcrypt-1.0.3
```
