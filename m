From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniorb: 4.2.0 -> 4.2.2
Date: Wed, 28 Feb 2018 08:15:09 +0000
Message-ID: <35930.c369155564@nixpkgs.nixlore.dev>
In-Reply-To: <35930@nixpkgs.nixlore.dev>
References: <35930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35930#issuecomment-369155564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35930&attempt_id=692d5f7e-f727-4325-972b-60d1a99cdc76)

Partial log (click to expand)
```
shrinking /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin/genior
shrinking /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin/omniNames
shrinking /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin/omnicpp
shrinking /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin/omkdepend
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/lib  /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin
patching script interpreter paths in /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2
/nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2/bin/omniidlrun.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bgicfr16p4h28a6p93fnkj5k9iwfwpjh-python-2.7.14/bin/python"
checking for references to /build in /nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2...
/nix/store/bz68hcg421qnmhr2s8pr7ybxwrdpiwzj-omniorb-4.2.2
```
