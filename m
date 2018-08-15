From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: 6.5.1 -> 6.5.2
Date: Wed, 15 Aug 2018 12:10:56 +0000
Message-ID: <45062.c413179100@nixpkgs.nixlore.dev>
In-Reply-To: <45062@nixpkgs.nixlore.dev>
References: <45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45062#issuecomment-413179100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45062&attempt_id=b77e0720-0a1c-4743-810c-f824ca786cd8)

Attempted: python2Packages.thumbor

The following builds were skipped because they don't evaluate on x86_64-linux: python3Packages.thumbor

Partial log (click to expand)
```
shrinking /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/lib/python2.7/site-packages/thumbor/ext/filters/_contrast.so
shrinking /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/lib/python2.7/site-packages/thumbor/ext/filters/_convolution.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/lib  /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/bin
patching script interpreter paths in /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2
checking for references to /build in /nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2...
wrapping `/nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/bin/thumbor'...
wrapping `/nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/bin/thumbor-config'...
wrapping `/nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2/bin/thumbor-url'...
/nix/store/nnc78wir57gg239nmyd5n3gsc0xfhm8w-python2.7-thumbor-6.5.2
```
