From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc_pre: 1.1pre15 -> 1.1pre16
Date: Tue, 12 Jun 2018 19:55:07 +0000
Message-ID: <41897.c396713027@nixpkgs.nixlore.dev>
In-Reply-To: <41897@nixpkgs.nixlore.dev>
References: <41897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41897#issuecomment-396713027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41897&attempt_id=9b350775-d6c3-47c2-90f1-7a4b7cc1b535)

Attempted: tinc_pre

Partial log (click to expand)
```
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0jkp18g2n3h2yivpyn0936crr1v2fpi-tinc-1.1pre16/sbin
patching script interpreter paths in /nix/store/d0jkp18g2n3h2yivpyn0936crr1v2fpi-tinc-1.1pre16
moving /nix/store/d0jkp18g2n3h2yivpyn0936crr1v2fpi-tinc-1.1pre16/sbin/* to /nix/store/d0jkp18g2n3h2yivpyn0936crr1v2fpi-tinc-1.1pre16/bin
gzipping man pages under /nix/store/bqw6sm29p74f5aq8r02cc01briggq3lq-tinc-1.1pre16-man/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bqw6sm29p74f5aq8r02cc01briggq3lq-tinc-1.1pre16-man
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4cyqqy4ixdh184hadwkny1sbclxsz73y-tinc-1.1pre16-info
/nix/store/d0jkp18g2n3h2yivpyn0936crr1v2fpi-tinc-1.1pre16
```
