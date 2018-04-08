From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.82 -> 1.83
Date: Sun, 08 Apr 2018 01:18:14 +0000
Message-ID: <38583.c379511068@nixpkgs.nixlore.dev>
In-Reply-To: <38583@nixpkgs.nixlore.dev>
References: <38583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38583#issuecomment-379511068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38583&attempt_id=083b5ba0-8af6-49f6-b0ca-daea18c9bfd2)

Attempted: cppcheck

Partial log (click to expand)
```
xsltproc -''-nonet -''-param man.charmap.use.subset "0" /nix/store/86kyikc8kh6ammp0q7jidzkqrppvlifw-docbook-xsl-1.79.1/xml/xsl/docbook/manpages/docbook.xsl man/cppcheck.1.xml
Note: Writing cppcheck.1
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hr4b1qa7lg3pfsb8zm8zmpgxdip28549-cppcheck-1.83/bin
patching script interpreter paths in /nix/store/hr4b1qa7lg3pfsb8zm8zmpgxdip28549-cppcheck-1.83
gzipping man pages under /nix/store/3g30jsm9gy69b47b8gziqp5prnb4khzl-cppcheck-1.83-man/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3g30jsm9gy69b47b8gziqp5prnb4khzl-cppcheck-1.83-man
/nix/store/hr4b1qa7lg3pfsb8zm8zmpgxdip28549-cppcheck-1.83
```
