From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: Drop 4_x release
Date: Thu, 22 Feb 2018 03:28:20 +0000
Message-ID: <35309.c367556210@nixpkgs.nixlore.dev>
In-Reply-To: <35309@nixpkgs.nixlore.dev>
References: <35309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35309#issuecomment-367556210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35309&attempt_id=a0742d4f-cf85-497d-9054-2b499092e161)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/lib  /nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/bin 
patching script interpreter paths in /nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/bin/opa-plugin-browser: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/bin/.opa-wrapped: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/bin/opa-plugin-builder: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310/bin/opa-create: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-opa-4310.drv-0 in /nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310...
/nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1
/nix/store/wdd4ma2x1dz36wc08g78n536glzv075q-nodejs-6.13.0
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310
```
