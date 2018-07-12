From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.5 -> 0.1.7 (noop), cleanup a bit to modern style
Date: Thu, 12 Jul 2018 22:51:59 +0000
Message-ID: <43441.c404674935@nixpkgs.nixlore.dev>
In-Reply-To: <43441@nixpkgs.nixlore.dev>
References: <43441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43441#issuecomment-404674935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43441&attempt_id=e445e98b-bf59-4255-8799-ebdb8a5a81a9)

Attempted: yices

Partial log (click to expand)
```
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 664 build/x86_64-apple-darwin16.3.0-release/dist/include/* /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/include
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/bin/* /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/bin
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/lib/* /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/lib
(cd /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/lib && ln -s -f libyices.2.dylib libyices.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-yices-2.6.0.drv-0/yices2-Yices-2.6.0'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/lib  /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0/bin
patching script interpreter paths in /nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0
/nix/store/kvp24xbpjja1dir7zk1168aj1d2642ai-yices-2.6.0
```
