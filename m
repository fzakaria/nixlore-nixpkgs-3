From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.16 -> 4.17
Date: Tue, 19 Jun 2018 20:31:17 +0000
Message-ID: <42259.c398535176@nixpkgs.nixlore.dev>
In-Reply-To: <42259@nixpkgs.nixlore.dev>
References: <42259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42259#issuecomment-398535176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42259&attempt_id=56ee809f-4aed-43cb-b0d3-73033ba585cb)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17
shrinking /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17/sbin/ethtool
gzipping man pages under /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17/sbin
patching script interpreter paths in /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17
checking for references to /build in /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17...
moving /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17/sbin/* to /nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17/bin
/nix/store/0c7f7vrrv1gh3wsd2qdzyc9r6x3bpmxi-ethtool-4.17
```
