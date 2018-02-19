From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.273 -> 1.9.0.329
Date: Mon, 19 Feb 2018 01:11:07 +0000
Message-ID: <35160.c366566263@nixpkgs.nixlore.dev>
In-Reply-To: <35160@nixpkgs.nixlore.dev>
References: <35160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35160#issuecomment-366566263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35160&attempt_id=54f83bda-4909-48eb-9025-df82ef17f918)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2sbfr9rcb8kz2avlvj6n81rb65v43ii-clojure-1.9.0.329/bin
patching script interpreter paths in /nix/store/v2sbfr9rcb8kz2avlvj6n81rb65v43ii-clojure-1.9.0.329
/nix/store/v2sbfr9rcb8kz2avlvj6n81rb65v43ii-clojure-1.9.0.329/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/v2sbfr9rcb8kz2avlvj6n81rb65v43ii-clojure-1.9.0.329/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqwv8cxy8vh8h7wixqkyy6hm1g16666w-clojure-1.9.0.329-prefix/libexec
patching script interpreter paths in /nix/store/dqwv8cxy8vh8h7wixqkyy6hm1g16666w-clojure-1.9.0.329-prefix
/nix/store/v2sbfr9rcb8kz2avlvj6n81rb65v43ii-clojure-1.9.0.329
```
