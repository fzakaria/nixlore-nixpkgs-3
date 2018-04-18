From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Wed, 18 Apr 2018 18:26:58 +0000
Message-ID: <39095.c382483909@nixpkgs.nixlore.dev>
In-Reply-To: <39095@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#issuecomment-382483909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39095&attempt_id=e2957e92-4be1-497f-a7d7-5e7787433da3)

Attempted: visualvm

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjimjb7crl0bvhja0b0yrk1mr2r6qm6f-visualvm-1.4/bin
patching script interpreter paths in /nix/store/rjimjb7crl0bvhja0b0yrk1mr2r6qm6f-visualvm-1.4
/nix/store/rjimjb7crl0bvhja0b0yrk1mr2r6qm6f-visualvm-1.4/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rjimjb7crl0bvhja0b0yrk1mr2r6qm6f-visualvm-1.4/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rjimjb7crl0bvhja0b0yrk1mr2r6qm6f-visualvm-1.4
```
