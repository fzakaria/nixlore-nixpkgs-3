From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 7.6 -> 7.7
Date: Mon, 30 Apr 2018 22:26:02 +0000
Message-ID: <39764.c385547304@nixpkgs.nixlore.dev>
In-Reply-To: <39764@nixpkgs.nixlore.dev>
References: <39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39764#issuecomment-385547304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39764&attempt_id=9813cec9-5ba6-42bf-8380-aab262505c41)

Attempted: html-xml-utils

Partial log (click to expand)
```
shrinking /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/bin/hxcount
shrinking /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/bin/hxcite
shrinking /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/bin/hxaddid
gzipping man pages under /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/bin
patching script interpreter paths in /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7
/nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7/bin/hxcite-mkbib: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7...
/nix/store/3wka86y5vjf6lx2s0lfqqsawz2y8v7gq-html-xml-utils-7.7
```
