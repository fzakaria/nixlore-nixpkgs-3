From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.3 -> 1.8.0
Date: Thu, 06 Sep 2018 06:50:38 +0000
Message-ID: <46135.c418984544@nixpkgs.nixlore.dev>
In-Reply-To: <46135@nixpkgs.nixlore.dev>
References: <46135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46135#issuecomment-418984544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46135&attempt_id=2a585a10-74d3-429d-873d-00d85c234fc4)

Attempted: ocamlPackages.re

Partial log (click to expand)
```
shrinking /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/posix/re_posix.cmxs
shrinking /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/perl/re_perl.cmxs
shrinking /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/pcre/re_pcre.cmxs
shrinking /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/str/re_str.cmxs
shrinking /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib/ocaml/4.06.1/site-lib/re/re.cmxs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0/lib
patching script interpreter paths in /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0
checking for references to /build in /nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0...
/nix/store/yhr40i5psr4wir7kqmd9kqzwyr9y1q6p-ocaml4.06.1-re-1.8.0
```
