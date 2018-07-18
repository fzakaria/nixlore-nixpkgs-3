From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.10.0 -> 1.10.1
Date: Wed, 18 Jul 2018 17:54:54 +0000
Message-ID: <43751.c406019431@nixpkgs.nixlore.dev>
In-Reply-To: <43751@nixpkgs.nixlore.dev>
References: <43751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43751#issuecomment-406019431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43751&attempt_id=99270d3f-387e-4a98-aea2-398f0c401166)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin/pgpring
shrinking /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin/pgpewrap
gzipping man pages under /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1
/nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/7dn8rrvjmigv13wgzlmgdg2l4m6q6bwx-perl-5.24.4/bin/perl -w"
/nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r1hgbv4vik0s4ls7fdsg7lb2bjaj8l0c-mutt-1.10.1...
```
