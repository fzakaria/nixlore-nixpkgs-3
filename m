From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.80 -> 1.82
Date: Thu, 08 Mar 2018 15:19:44 +0000
Message-ID: <36504.c371518558@nixpkgs.nixlore.dev>
In-Reply-To: <36504@nixpkgs.nixlore.dev>
References: <36504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36504#issuecomment-371518558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36504&attempt_id=ffec27b2-d273-415b-b388-4b8836c97a92)

Partial log (click to expand)
```
xsltproc -''-nonet -''-param man.charmap.use.subset "0" /nix/store/czwfszrfnjsnlbv9ssgq9c60fmxfx3j3-docbook-xsl-1.79.1/xml/xsl/docbook/manpages/docbook.xsl man/cppcheck.1.xml
Note: Writing cppcheck.1
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xr9dp4x0szlnlp7gjjxhv92zxbi300xx-cppcheck-1.82/bin
patching script interpreter paths in /nix/store/xr9dp4x0szlnlp7gjjxhv92zxbi300xx-cppcheck-1.82
gzipping man pages under /nix/store/ma04d6zrvhi1rwl5ryjgm5a18nlh5lqn-cppcheck-1.82-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ma04d6zrvhi1rwl5ryjgm5a18nlh5lqn-cppcheck-1.82-man
/nix/store/xr9dp4x0szlnlp7gjjxhv92zxbi300xx-cppcheck-1.82
```
