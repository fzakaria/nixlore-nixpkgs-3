From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.10.1
Date: Mon, 23 Jul 2018 20:21:54 +0000
Message-ID: <44026.c407188331@nixpkgs.nixlore.dev>
In-Reply-To: <44026@nixpkgs.nixlore.dev>
References: <44026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44026#issuecomment-407188331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44026&attempt_id=fbbd62f1-7dfd-486e-a6de-2ff2d3e5a2ba)

Attempted: mutt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1/share/man/
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1
/nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/yriskhhrc06lfh6hi8ivxx3s7yyhn09a-perl-5.24.3/bin/perl -w"
/nix/store/ja65xgfmhq584wr4fhg6mx6hgnknw4bv-mutt-1.10.1
```
