From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 7.6 -> 7.7
Date: Mon, 30 Apr 2018 22:24:41 +0000
Message-ID: <39764.c385547034@nixpkgs.nixlore.dev>
In-Reply-To: <39764@nixpkgs.nixlore.dev>
References: <39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39764#issuecomment-385547034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39764&attempt_id=8d570594-ee28-4ffa-8e4f-0b2b726f4c71)

Attempted: html-xml-utils

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 hxaddid.1 asc2xml.1 hxcite.1 hxcite-mkbib.1 hxcopy.1 hxcount.1 hxextract.1 hxclean.1 hxprune.1 hxincl.1 hxindex.1 hxmkbib.1 hxmultitoc.1 hxname2id.1 hxnormalize.1 hxnum.1 hxpipe.1 hxprintlinks.1 hxremove.1 hxtabletrans.1 hxtoc.1 hxuncdata.1 hxunent.1 hxunpipe.1 hxunxmlns.1 hxwls.1 xml2asc.1 hxxmlns.1 hxref.1 hxselect.1 hxnsxml.1 '/nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-html-xml-utils-7.7.drv-0/html-xml-utils-7.7'
make[1]: Leaving directory '/private/tmp/nix-build-html-xml-utils-7.7.drv-0/html-xml-utils-7.7'
post-installation fixup
gzipping man pages under /nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7/bin
patching script interpreter paths in /nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7
/nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7/bin/hxcite-mkbib: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/7wfg7fk2sxnnhdzqz95zvvm2vg7ahmhg-html-xml-utils-7.7
```
