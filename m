From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.dogecoin: use boost165
Date: Sat, 10 Mar 2018 02:04:55 +0000
Message-ID: <36718.c371993817@nixpkgs.nixlore.dev>
In-Reply-To: <36718@nixpkgs.nixlore.dev>
References: <36718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36718#issuecomment-371993817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36718&attempt_id=0c867f72-4774-4509-95fd-c5b68c4727ac)

Partial log (click to expand)
```
shrinking /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/bin/dogecoin-cli
shrinking /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/bin/test_dogecoin-qt
shrinking /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/bin/dogecoin-tx
shrinking /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/bin/dogecoin-qt
shrinking /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/lib/libbitcoinconsensus.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/lib  /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0/bin 
patching script interpreter paths in /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0
checking for references to /tmp/nix-build-dogecoin-1.10.0.drv-0 in /nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0...
/nix/store/cwad4wqzvyxc9fqsn2dynn3q9zxgdaka-dogecoin-1.10.0
```
