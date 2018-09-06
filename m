From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.19 -> 4.20
Date: Thu, 06 Sep 2018 23:09:01 +0000
Message-ID: <46227.c419270224@nixpkgs.nixlore.dev>
In-Reply-To: <46227@nixpkgs.nixlore.dev>
References: <46227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46227#issuecomment-419270224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46227&attempt_id=b9e3235e-5fbd-4153-b397-8d2f475ee1cf)

Attempted: nspr

Partial log (click to expand)
```
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20/lib/libplc4.dylib: fixing dylib
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20/lib/libplds4.dylib: fixing dylib
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20/lib/libnspr4.dylib: fixing dylib
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20/lib/libplc4.dylib: fixing dylib
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20/lib/libplds4.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fqkpgg7f5ghdrxk6idjf8nm27gy5srn5-nspr-4.20-dev/lib  /nix/store/fqkpgg7f5ghdrxk6idjf8nm27gy5srn5-nspr-4.20-dev/bin
patching script interpreter paths in /nix/store/fqkpgg7f5ghdrxk6idjf8nm27gy5srn5-nspr-4.20-dev
/nix/store/fqkpgg7f5ghdrxk6idjf8nm27gy5srn5-nspr-4.20-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/zc0mf6rhaiknxnvilxfvx50bn0v5p7gm-nspr-4.20
```
