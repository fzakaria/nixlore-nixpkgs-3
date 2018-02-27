From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 7.1 -> 7.6
Date: Tue, 27 Feb 2018 03:33:39 +0000
Message-ID: <35732.c368736111@nixpkgs.nixlore.dev>
In-Reply-To: <35732@nixpkgs.nixlore.dev>
References: <35732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35732#issuecomment-368736111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35732&attempt_id=51aafe7a-7492-46ad-900f-c037c4e2dbe0)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 hxaddid.1 asc2xml.1 hxcite.1 hxcite-mkbib.1 hxcopy.1 hxcount.1 hxextract.1 hxclean.1 hxprune.1 hxincl.1 hxindex.1 hxmkbib.1 hxmultitoc.1 hxname2id.1 hxnormalize.1 hxnum.1 hxpipe.1 hxprintlinks.1 hxremove.1 hxtabletrans.1 hxtoc.1 hxuncdata.1 hxunent.1 hxunpipe.1 hxunxmlns.1 hxwls.1 xml2asc.1 hxxmlns.1 hxref.1 hxselect.1 hxnsxml.1 '/nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-html-xml-utils-7.6.drv-0/html-xml-utils-7.6'
make[1]: Leaving directory '/private/tmp/nix-build-html-xml-utils-7.6.drv-0/html-xml-utils-7.6'
post-installation fixup
gzipping man pages under /nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6/bin
patching script interpreter paths in /nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6
/nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6/bin/hxcite-mkbib: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/8q2g2f5iyrh7mvz05rdai78p9ih9r9gp-html-xml-utils-7.6
```
