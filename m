From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: 2.3.1 -> 2.4
Date: Fri, 24 Aug 2018 11:23:36 +0000
Message-ID: <45573.c415730954@nixpkgs.nixlore.dev>
In-Reply-To: <45573@nixpkgs.nixlore.dev>
References: <45573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45573#issuecomment-415730954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45573&attempt_id=014df686-71cf-46b8-847a-251510907574)

Attempted: inadyn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4
shrinking /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4/sbin/inadyn
gzipping man pages under /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4/sbin
patching script interpreter paths in /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4
checking for references to /build in /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4...
moving /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4/sbin/* to /nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4/bin
/nix/store/pp73yfsipsis3kmlc8ap512w9bdyzcqq-inadyn-2.4
```
