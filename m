From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Sun, 04 Mar 2018 18:18:21 +0000
Message-ID: <35926.c370250810@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-370250810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=2d85093f-8a75-4098-885f-38fe24cf6c51)

Partial log (click to expand)
```
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18/lib/libplc4.dylib: fixing dylib
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18/lib/libplds4.dylib: fixing dylib
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18/lib/libnspr4.dylib: fixing dylib
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18/lib/libplc4.dylib: fixing dylib
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18/lib/libplds4.dylib: fixing dylib
strip is /nix/store/rvymra6h3fi2ilva6jixi3cxfi1r0fd4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbgl510dxp69aqq0ibj51nkkvhk3xqap-nspr-4.18-dev/lib  /nix/store/kbgl510dxp69aqq0ibj51nkkvhk3xqap-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/kbgl510dxp69aqq0ibj51nkkvhk3xqap-nspr-4.18-dev
/nix/store/kbgl510dxp69aqq0ibj51nkkvhk3xqap-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/jgmhlz2xjb3ymwqm522mw1x9fyzl1qys-bash-4.4-p12/bin/sh"
/nix/store/j8p4vqhc849mm5yxi0f4vxxcnxymx593-nspr-4.18
```
