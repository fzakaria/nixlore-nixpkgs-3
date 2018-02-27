From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 7.1 -> 7.6
Date: Tue, 27 Feb 2018 03:40:42 +0000
Message-ID: <35732.c368737212@nixpkgs.nixlore.dev>
In-Reply-To: <35732@nixpkgs.nixlore.dev>
References: <35732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35732#issuecomment-368737212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35732&attempt_id=4bfadb4c-b2b4-43d5-bf81-0ca0aa67f7f4)

Partial log (click to expand)
```
shrinking /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/bin/hxcount
shrinking /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/bin/hxcite
shrinking /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/bin/hxaddid
gzipping man pages under /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/bin
patching script interpreter paths in /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6
/nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6/bin/hxcite-mkbib: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6...
/nix/store/k1qdyd5g71l90h6i7h7hjpl2678cjvr5-html-xml-utils-7.6
```
