From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.83 -> 1.84
Date: Thu, 14 Jun 2018 15:47:40 +0000
Message-ID: <42020.c397343528@nixpkgs.nixlore.dev>
In-Reply-To: <42020@nixpkgs.nixlore.dev>
References: <42020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42020#issuecomment-397343528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42020&attempt_id=a8cfbb95-8ac8-44f2-b870-cca3f335e734)

Attempted: cppcheck

Partial log (click to expand)
```
xsltproc -''-nonet -''-param man.charmap.use.subset "0" /nix/store/w2n30csqnr3a3wd0cfwx7dgbxbsk8qwv-docbook-xsl-1.79.1/xml/xsl/docbook/manpages/docbook.xsl man/cppcheck.1.xml
Note: Writing cppcheck.1
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l7a34a9vsn8rpxia6dxg1qmibca1jcf-cppcheck-1.84/bin
patching script interpreter paths in /nix/store/7l7a34a9vsn8rpxia6dxg1qmibca1jcf-cppcheck-1.84
gzipping man pages under /nix/store/2zii36mzs8f1nna6082az5691rvlq153-cppcheck-1.84-man/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2zii36mzs8f1nna6082az5691rvlq153-cppcheck-1.84-man
/nix/store/7l7a34a9vsn8rpxia6dxg1qmibca1jcf-cppcheck-1.84
```
