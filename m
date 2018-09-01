From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason: remove spurious dependency on opam
Date: Sat, 01 Sep 2018 04:56:27 +0000
Message-ID: <45892.c417833164@nixpkgs.nixlore.dev>
In-Reply-To: <45892@nixpkgs.nixlore.dev>
References: <45892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45892#issuecomment-417833164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45892&attempt_id=5604611c-2842-4829-9c35-542b715924d7)

Attempted: reason

Partial log (click to expand)
```
Processing file reason.install as reason.
Processing file rtop.install as rtop.
post-installation fixup
moving /nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/doc to /nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/share/doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/lib  /nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/bin
patching script interpreter paths in /nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3
/nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/99sracn8p06w9lqpnx7aqysq268k5wmg-ocaml-4.06.1/bin/ocaml"
/nix/store/hc9fxazm8vbwcwyghy60yzw8kdhsqp44-ocaml4.06.1-reason-3.3.3
```
