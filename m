From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 03:09:13 +0000
Message-ID: <30429.c337447642@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-337447642
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2nd failure seems to be unrelated to PR (network failure). The one on macos I am not sure why it fails on why it installs this peculiar set of applications . How can I run that test locally ?
```
rm: missing operand

Try 'rm --help' for more information.

builder for ‘/nix/store/l0388f94ajl8shsjnnmj5jqyxdvx23cg-gpgme-1.9.0.drv’ failed with exit code 123

error: build of ‘/nix/store/l0388f94ajl8shsjnnmj5jqyxdvx23cg-gpgme-1.9.0.drv’ failed

The invocation of "nix-build -A nasty -A sylpheed -A python27Packages.notmuch -A libsForQt5.qgpgme -A python36Packages.afew -A notmuch -A gpgstats -A gmime3 -A sup -A gpgme -A grepm -A python36Packages.notmuch -A muchsync -A neomutt -A dar -A mutt -A python27Packages.afew -A mutt-with-sidebar -A minikube -A python36Packages.pygpgme -A python27Packages.pygpgme -A libsForQt56.qgpgme /Users/travis/.nox/nixpkgs" failed
```
