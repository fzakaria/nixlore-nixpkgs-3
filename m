From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.11.0 -> 1.11.1
Date: Sun, 23 Sep 2018 11:59:01 +0000
Message-ID: <47211.c423811307@nixpkgs.nixlore.dev>
In-Reply-To: <47211@nixpkgs.nixlore.dev>
References: <47211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47211#issuecomment-423811307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47211&attempt_id=f7a0d780-2e86-47a0-b0dc-6ecd6785eda8)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/lib  /nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/bin
patching script interpreter paths in /nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1
/nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/965nqm136r3b11s4qv2kxflzm0czpjrk-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1...
wrapping `/nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/bin/pre-commit-validate-manifest'...
wrapping `/nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/bin/pre-commit-validate-config'...
wrapping `/nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1/bin/pre-commit'...
/nix/store/8znx601bplznc2igl0v9i74m5qvck2wb-pre_commit-1.11.1
```
