From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.5.0 -> 3.6.1
Date: Wed, 03 Oct 2018 22:04:50 +0000
Message-ID: <47818.c426819485@nixpkgs.nixlore.dev>
In-Reply-To: <47818@nixpkgs.nixlore.dev>
References: <47818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47818#issuecomment-426819485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47818&attempt_id=c9b43bdd-2469-476a-a6e1-8436296be1b2)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/lib/copyq/plugins/libitemtext.so
shrinking /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/lib/copyq/plugins/libitemsync.so
shrinking /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/bin/copyq
gzipping man pages under /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/lib  /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1/bin
patching script interpreter paths in /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1
checking for references to /build in /nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1...
postPatchMkspecs
/nix/store/5p2vxh2y1hvdaky6ipdp3m5w73slkx21-CopyQ-3.6.1
```
