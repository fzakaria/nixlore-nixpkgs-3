From: "develop7" <develop7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing hledger and hledger-ui to the same env
Date: Mon, 14 Jan 2019 11:32:26 +0000
Message-ID: <53936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53936
X-GitHub-Login: develop7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to install `hledger` and `hledger-ui` in the same environment due to following error:

`error: packages '/nix/store/yfjgzma08j3f72jgkwnsjhpi3316c0ia-hledger-1.12.1/share/info/hledger-ui.info' and '/nix/store/wif0xf7j9jx4sgg05gb61944fgnvaw12-hledger-ui-1.12.1/share/info/hledger-ui.info' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)`

### Steps to reproduce

- `nix-env -i hledger hledger-ui`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12-1-default, openSUSE Tumbleweed, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(develop7): `"nixpkgs-19.03pre166308.626233eee6e"`
 - nixpkgs: `/home/develop7/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53936
