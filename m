From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6: add patch to fix missing header
Date: Thu, 21 Jun 2018 17:05:14 +0000
Message-ID: <42332.c399175497@nixpkgs.nixlore.dev>
In-Reply-To: <42332@nixpkgs.nixlore.dev>
References: <42332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42332#issuecomment-399175497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42332&attempt_id=9e870079-be49-40f1-b741-aa49740225ea)

Attempted: llvm_6

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/13y41yvs24b5hkpmi09g6jlq51rilibh-llvm-6.0.0-python
/nix/store/13y41yvs24b5hkpmi09g6jlq51rilibh-llvm-6.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15/bin/python2.7"
/nix/store/13y41yvs24b5hkpmi09g6jlq51rilibh-llvm-6.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15/bin/python2.7"
/nix/store/13y41yvs24b5hkpmi09g6jlq51rilibh-llvm-6.0.0-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15/bin/python2.7"
/nix/store/13y41yvs24b5hkpmi09g6jlq51rilibh-llvm-6.0.0-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15/bin/python2.7"
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v48dqygqk2hanw2imd9yzpvvr5fji0nc-llvm-6.0.0-lib/lib
patching script interpreter paths in /nix/store/v48dqygqk2hanw2imd9yzpvvr5fji0nc-llvm-6.0.0-lib
/nix/store/js4p91hs2348ppiki6857qx9cm0ygvvy-llvm-6.0.0
```
