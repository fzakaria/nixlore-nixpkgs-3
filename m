From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Mon, 27 Aug 2018 07:22:52 +0000
Message-ID: <45642.c416138476@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416138476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=5a8661c2-41f4-45c7-912a-504a6b922a07)

Attempted: mandoc

Partial log (click to expand)
```
shrinking /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/bin/man
shrinking /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/bin/demandoc
shrinking /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/bin/mandoc
gzipping man pages under /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/bin  /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/sbin
patching script interpreter paths in /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4
checking for references to /build in /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4...
moving /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/sbin/* to /nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4/bin
/nix/store/gi20z6961jk9rz2h01ix46c4jqnp4q0l-mandoc-1.14.4
```
