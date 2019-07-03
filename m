From: "josephsdavid" <josephsdavid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git and SSL do not work in nix-shell
Date: Wed, 03 Jul 2019 00:55:57 +0000
Message-ID: <64212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64212
X-GitHub-Login: josephsdavid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`git` and all `ssl` related operations in nix-shell


### Steps to reproduce
`git clone https://github.com/josephsdavid/forecastR.git`


## Technical details

``` - system: `"x86_64-linux"`
 - host os: `Linux 5.1.15, NixOS, 19.09pre184452.5a7ab1963a9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dj): `"home-manager, nixpkgs-19.09pre174594.0c0954781e2"`
 - channels(root): `"nixos-19.09pre184452.5a7ab1963a9, nixpkgs-19.09pre178895.9ebc6ad944c"`
 - channels(david): `"home-manager, nixpkgs-19.09pre184398.d98a165de78"`
 - nixpkgs: `/home/david/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64212
