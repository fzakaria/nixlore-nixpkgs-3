From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: make cross-compile on windows
Date: Thu, 22 Nov 2018 21:46:05 +0000
Message-ID: <50928.c441124281@nixpkgs.nixlore.dev>
In-Reply-To: <50928@nixpkgs.nixlore.dev>
References: <50928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50928#issuecomment-441124281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50928&attempt_id=5397bd04-8747-42b8-b86d-fcf25932cd46)

Attempted: direnv, go_1_11

Partial log (click to expand)
```
cp -R man/*.1 /nix/store/qw76dl1dqg25529n1myk7aziapsvf1bl-direnv-2.18.1-bin/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/qw76dl1dqg25529n1myk7aziapsvf1bl-direnv-2.18.1-bin/share/man/
strip is /nix/store/4wic98ibvzb79nfrlq4gjpnys6d1ywl6-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qw76dl1dqg25529n1myk7aziapsvf1bl-direnv-2.18.1-bin/bin
patching script interpreter paths in /nix/store/qw76dl1dqg25529n1myk7aziapsvf1bl-direnv-2.18.1-bin
strip is /nix/store/4wic98ibvzb79nfrlq4gjpnys6d1ywl6-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/brd8j1bv3pixj2lgvf6pw8mxy5pwmc83-direnv-2.18.1
/nix/store/qw76dl1dqg25529n1myk7aziapsvf1bl-direnv-2.18.1-bin
/nix/store/9ay538168bq5yr5khnwillhxiwyir1rp-go-1.11.2
```
