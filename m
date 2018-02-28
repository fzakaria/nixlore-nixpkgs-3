From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythia: 8.219 -> 8.226
Date: Wed, 28 Feb 2018 03:28:31 +0000
Message-ID: <35980.c369109603@nixpkgs.nixlore.dev>
In-Reply-To: <35980@nixpkgs.nixlore.dev>
References: <35980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35980#issuecomment-369109603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35980&attempt_id=ea5b6bfd-ebf6-4074-a6ec-ca2d3a7e20e7)

Partial log (click to expand)
```
rsync -a include/* /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/include --exclude .svn
rsync -a lib/* /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/lib --exclude .svn
rsync -a share/Pythia8/* /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/share/Pythia8 --exclude .svn
rsync -a examples /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/share/Pythia8 --exclude .svn
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/lib  /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/bin
patching script interpreter paths in /nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226
/nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226/bin/pythia8-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/r5db2yjvslzj4r5n2xrhp3fviy7vwvqr-pythia-8.226
```
