From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLFeedPP: init at 0.95
Date: Tue, 23 Oct 2018 17:49:53 +0000
Message-ID: <48816.c432350317@nixpkgs.nixlore.dev>
In-Reply-To: <48816@nixpkgs.nixlore.dev>
References: <48816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48816#issuecomment-432350317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48816&attempt_id=c7df3cbf-1a83-41b9-abbc-22722459038b)

Attempted: perl526Packages.XMLFeedPP, perl528Packages.XMLFeedPP, perldevelPackages.XMLFeedPP

Partial log (click to expand)
```
Removing empty /nix/store/pl3d0xz8bkqrfnnz6hhk5iak58nhvjyq-perl5.26.2-XML-FeedPP-0.95/share/man/ and (possibly) its parents
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pl3d0xz8bkqrfnnz6hhk5iak58nhvjyq-perl5.26.2-XML-FeedPP-0.95/lib
patching script interpreter paths in /nix/store/pl3d0xz8bkqrfnnz6hhk5iak58nhvjyq-perl5.26.2-XML-FeedPP-0.95
gzipping man pages under /nix/store/5jqz3bl2594hki5294c6qx5q7gkqdipw-perl5.26.2-XML-FeedPP-0.95-devdoc/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5jqz3bl2594hki5294c6qx5q7gkqdipw-perl5.26.2-XML-FeedPP-0.95-devdoc
/nix/store/pl3d0xz8bkqrfnnz6hhk5iak58nhvjyq-perl5.26.2-XML-FeedPP-0.95
/nix/store/384hli2pc7agyk633i5gxviq31w8gzz6-perl5.28.0-XML-FeedPP-0.95
/nix/store/3mgf64p8wl9l19a4j1s9r8v3nl973cgk-perl5.29.3-XML-FeedPP-0.95
```
