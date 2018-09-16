From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 19:49:12 +0000
Message-ID: <46577.c421821276@nixpkgs.nixlore.dev>
In-Reply-To: <46577@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#issuecomment-421821276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46577&attempt_id=653e1cda-a730-4fad-99a2-78c617f50d7a)

Attempted: tsung

Partial log (click to expand)
```
install -pm 0644 ./src/templates/style/bootstrap.min.js ./src/templates/style/dygraph-combined.js ./src/templates/style/jquery.min.js ./src/templates/style/dashboard.css ./src/templates/style/docs.min.css ./src/templates/style/bootstrap.min.css /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/share/tsung/templates/style
install -pm 0644 tsung-1.0.dtd /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/share/tsung//
post-installation fixup
gzipping man pages under /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/lib  /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/bin
patching script interpreter paths in /nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0
/nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/bin/tsung: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0/bin/tsung-recorder: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/k4qish4vcyadlms8ssnhfw2fvn9knl8n-tsung-1.7.0
```
