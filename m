From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.326 -> 1.9.0.273, refactor, closes #35136
Date: Sun, 18 Feb 2018 19:51:12 +0000
Message-ID: <35140.c366542245@nixpkgs.nixlore.dev>
In-Reply-To: <35140@nixpkgs.nixlore.dev>
References: <35140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35140#issuecomment-366542245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35140&attempt_id=d262b6ca-3ece-4f6a-9846-fba879d93e45)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xl0x501lc61d8k50dpkgzrbxmnf7qp5i-clojure-1.9.0.273/bin
patching script interpreter paths in /nix/store/xl0x501lc61d8k50dpkgzrbxmnf7qp5i-clojure-1.9.0.273
/nix/store/xl0x501lc61d8k50dpkgzrbxmnf7qp5i-clojure-1.9.0.273/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/xl0x501lc61d8k50dpkgzrbxmnf7qp5i-clojure-1.9.0.273/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vaynqm35q8nxrqi0sb50lj6dbmygcg4m-clojure-1.9.0.273-prefix/libexec
patching script interpreter paths in /nix/store/vaynqm35q8nxrqi0sb50lj6dbmygcg4m-clojure-1.9.0.273-prefix
/nix/store/xl0x501lc61d8k50dpkgzrbxmnf7qp5i-clojure-1.9.0.273
```
