From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-langserver: init at unstable-2018-03-05
Date: Mon, 12 Mar 2018 15:10:12 +0000
Message-ID: <36861.c372343680@nixpkgs.nixlore.dev>
In-Reply-To: <36861@nixpkgs.nixlore.dev>
References: <36861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36861#issuecomment-372343680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36861&attempt_id=ec46b5e4-7e32-4817-823d-485c0f1d42d7)

Attempted: go-langserver

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1b6pq15pajrakp0yixccj462zgfbiaw-go-langserver-unstable-2018-03-05-bin/bin
patching script interpreter paths in /nix/store/f1b6pq15pajrakp0yixccj462zgfbiaw-go-langserver-unstable-2018-03-05-bin
checking for references to /build in /nix/store/f1b6pq15pajrakp0yixccj462zgfbiaw-go-langserver-unstable-2018-03-05-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/7p79xqx10x0qsah5880mddb7y6faq1yz-go-langserver-unstable-2018-03-05
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7p79xqx10x0qsah5880mddb7y6faq1yz-go-langserver-unstable-2018-03-05
/nix/store/7p79xqx10x0qsah5880mddb7y6faq1yz-go-langserver-unstable-2018-03-05/share/go/src/github.com/sourcegraph/go-langserver/brew/generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/7p79xqx10x0qsah5880mddb7y6faq1yz-go-langserver-unstable-2018-03-05...
/nix/store/f1b6pq15pajrakp0yixccj462zgfbiaw-go-langserver-unstable-2018-03-05-bin
```
