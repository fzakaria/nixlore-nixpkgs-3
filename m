From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.11 -> 2.3.12
Date: Thu, 09 Aug 2018 03:44:22 +0000
Message-ID: <44807.c411627349@nixpkgs.nixlore.dev>
In-Reply-To: <44807@nixpkgs.nixlore.dev>
References: <44807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44807#issuecomment-411627349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44807&attempt_id=f7a2828e-d190-41f9-b04d-de8f91ad2f16)

Attempted: bear

Partial log (click to expand)
```
-- Installing: /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/lib/bear/libear.dylib
-- Installing: /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/bin/bear
-- Installing: /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/share/man/man1/bear.1
post-installation fixup
gzipping man pages under /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/lib  /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/bin
patching script interpreter paths in /nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12
/nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
/nix/store/3ywlxn7awblaaj8gklrqj6i17ycyc4kn-bear-2.3.12
```
