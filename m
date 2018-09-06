From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.3 -> 1.8.0
Date: Thu, 06 Sep 2018 06:50:52 +0000
Message-ID: <46135.c418984602@nixpkgs.nixlore.dev>
In-Reply-To: <46135@nixpkgs.nixlore.dev>
References: <46135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46135#issuecomment-418984602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46135&attempt_id=9a6e6a1b-d6ab-44e3-a9d6-66d7c5b51fa9)

Attempted: ocamlPackages.re

Partial log (click to expand)
```
shrinking /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/pcre/re_pcre.cmxs
shrinking /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/perl/re_perl.cmxs
shrinking /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/re.cmxs
shrinking /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/emacs/re_emacs.cmxs
shrinking /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/str/re_str.cmxs
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0/lib
patching script interpreter paths in /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0
checking for references to /build in /nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0...
/nix/store/92jy4ccqyc91x5n2wv3l2kr488jsj35j-ocaml4.06.1-re-1.8.0
```
