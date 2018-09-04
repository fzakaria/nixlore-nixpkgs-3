From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 21:04:05 +0000
Message-ID: <45970.c418517226@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418517226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=cf562d50-8830-45c2-85ce-04db62090cee)

Attempted: skalibs, execline, s6-portable-utils, s6-dns, s6-networking, s6

The following builds were skipped because they don't evaluate on x86_64-darwin: s6-linux-utils, s6-rc

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/s167n75ch702plb3nws0rppv2z163i4y-s6-portable-utils-2.2.1.2-doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ba0xwb39ckxwsci08vmwiwisraz84baf-s6-portable-utils-2.2.1.2
Checking for remaining source files
/nix/store/s8bf2ji5w2rkixp7mbggkz9bnfmr2frh-skalibs-2.7.0.0-lib
/nix/store/3grv4gn2p6mbfp0y5lxz5zh9wv44nwq4-execline-2.5.0.1-bin
/nix/store/kj3xmqh3h4i7r4yz71q11aiylib5hyx4-s6-portable-utils-2.2.1.2-bin
/nix/store/z78r5aizi13842i8nzzl4bjhrcxqlqd7-s6-dns-2.3.0.1-bin
/nix/store/jjqjc960xga8iac17p20yg1l9v5rwhh4-s6-networking-2.3.0.3-bin
/nix/store/qlfivgf0lsi4dlwaq0ks2k9m4yy1rwqn-s6-2.7.2.0
```
