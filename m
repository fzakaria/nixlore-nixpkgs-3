From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 28 Aug 2018 16:18:26 +0000
Message-ID: <45432.c416648873@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416648873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=c6f3fbc5-47a2-4a0a-8821-9ca9cb3660b3)

Attempted: texlive.bin.core, texlive.bin.core-big

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hnbws1vslkkjxmkdigrs3pa17kj1s9zp-texlive-core-big.bin-2018-metapost/bin
patching script interpreter paths in /nix/store/hnbws1vslkkjxmkdigrs3pa17kj1s9zp-texlive-core-big.bin-2018-metapost
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zh78jc3rjhxyf4mp1869wfj1hwm1m4x3-texlive-core-big.bin-2018-luatex/bin
patching script interpreter paths in /nix/store/zh78jc3rjhxyf4mp1869wfj1hwm1m4x3-texlive-core-big.bin-2018-luatex
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yjfcs5523pnq1a4k4b51k9v7xbhlkzr-texlive-core-big.bin-2018-xetex/bin
patching script interpreter paths in /nix/store/5yjfcs5523pnq1a4k4b51k9v7xbhlkzr-texlive-core-big.bin-2018-xetex
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018
/nix/store/x7s31dg8wpbjgg5iqnq9rfclzi2wjwdd-texlive-core-big.bin-2018
```
