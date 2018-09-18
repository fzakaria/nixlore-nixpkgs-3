From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.10.4 -> 1.11.0
Date: Tue, 18 Sep 2018 11:46:08 +0000
Message-ID: <46824.c422361215@nixpkgs.nixlore.dev>
In-Reply-To: <46824@nixpkgs.nixlore.dev>
References: <46824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46824#issuecomment-422361215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46824&attempt_id=9cfdd895-1ea7-481b-b4d6-a863e3c76404)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
/private/tmp/nix-build-pre_commit-1.11.0.drv-0/pre_commit-1.11.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/lib  /nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/bin
patching script interpreter paths in /nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0
/nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python"
wrapping `/nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/bin/pre-commit-validate-manifest'...
wrapping `/nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/bin/pre-commit-validate-config'...
wrapping `/nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0/bin/pre-commit'...
/nix/store/45mrrf71c0cz8inl7zzvz97n6a74k0dx-pre_commit-1.11.0
```
