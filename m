From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.io-page: 1.6.1 -> 2.0.1
Date: Mon, 20 Aug 2018 19:13:44 +0000
Message-ID: <45393.c414430049@nixpkgs.nixlore.dev>
In-Reply-To: <45393@nixpkgs.nixlore.dev>
References: <45393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45393#issuecomment-414430049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45393&attempt_id=8780984b-b1b2-4247-a19e-a176922a3b6e)

Attempted: ocamlPackages.io-page

Partial log (click to expand)
```
shrinking /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib/ocaml/4.05.0/site-lib/stublibs/dllio_page_xen_stubs.so
shrinking /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib/ocaml/4.05.0/site-lib/stublibs/dllio_page_unix_stubs.so
shrinking /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib/ocaml/4.05.0/site-lib/io-page/io_page.cmxs
shrinking /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib/ocaml/4.05.0/site-lib/io-page-unix/io_page_unix.cmxs
shrinking /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib/ocaml/4.05.0/site-lib/io-page-xen/io_page_xen.cmxs
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1/lib
patching script interpreter paths in /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1
checking for references to /build in /nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1...
/nix/store/jly8h0ii6brpj1djhin67shi80n0b9ii-ocaml4.05.0-io-page-2.0.1
```
