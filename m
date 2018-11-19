From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.6 -> 0.7.7
Date: Mon, 19 Nov 2018 09:27:12 +0000
Message-ID: <50692.c439826173@nixpkgs.nixlore.dev>
In-Reply-To: <50692@nixpkgs.nixlore.dev>
References: <50692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50692#issuecomment-439826173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50692&attempt_id=ed880421-c683-4115-b847-15a55d2859c0)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 dict/pl /nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7/share/mwic/dict/pl
# manual page:
install -p -D -m644 doc/mwic.1 /nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7/share/man/man1/mwic.1
post-installation fixup
gzipping man pages under /nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7/bin
patching script interpreter paths in /nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7
/nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python3"
/nix/store/16ipkys3m11vmf5y9lrcwwhhzhppprhl-mwic-0.7.7
```
