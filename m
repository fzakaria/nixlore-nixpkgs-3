From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.14 -> 3.3.15
Date: Fri, 07 Sep 2018 09:49:06 +0000
Message-ID: <46305.c419386449@nixpkgs.nixlore.dev>
In-Reply-To: <46305@nixpkgs.nixlore.dev>
References: <46305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46305#issuecomment-419386449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46305&attempt_id=16bc3a91-f6ef-489b-9693-54391d686b2b)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/bin/arangoexport
shrinking /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/bin/arangodump
shrinking /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/bin/arangobench
gzipping man pages under /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/bin  /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/sbin
patching script interpreter paths in /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15
checking for references to /build in /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15...
moving /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/sbin/* to /nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15/bin
/nix/store/jfsnh66sz2xai4452knphgxvfw2lsmki-arangodb-3.3.15
```
