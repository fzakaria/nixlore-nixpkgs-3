From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Biber shebang error
Date: Tue, 14 May 2019 22:08:28 +0000
Message-ID: <61520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61520
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Biber throws the following error
```
/usr/bin/env: ‘perl -I/nix/store/jq7q89w657sh98mgzqmlby25nagp80ak-perl-5.28.2/lib/perl5/site_perl -I/nix/store/sla00g54d3nwmdd0’: No such file or directory
/usr/bin/env: use -[v]S to pass options in shebang lines
```


### Steps to reproduce
Install `texlive.combined.scheme-full`
run `biber` from command line or emacs


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.41, NixOS, 19.09pre179307.bc94dcf5002 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(alex): `""`
 - channels(root): `"nixos-19.09pre179307.bc94dcf5002"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61520
