From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: 20180801_a -> 20180901_a
Date: Fri, 07 Sep 2018 16:16:06 +0000
Message-ID: <46159.c419490438@nixpkgs.nixlore.dev>
In-Reply-To: <46159@nixpkgs.nixlore.dev>
References: <46159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46159#issuecomment-419490438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46159&attempt_id=1923c297-5387-44b1-880a-999db19f15d5)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec/lib/libginc.so
shrinking /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec/lib/libclassfit.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec  /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/bin
patching script interpreter paths in /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b
/nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w"
/nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w"
/nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w"
/nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/3dnsgmz6idw9as9mfdvg5vsj5bahwpr1-gildas-20180801_b...
```
