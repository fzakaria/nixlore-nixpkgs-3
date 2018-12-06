From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quassel-webserver: fails to build
Date: Thu, 06 Dec 2018 10:44:17 +0000
Message-ID: <51614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


happens on ae49c73644c05f1eaf8fbd5e88d0971e3dd6a8c5

```
$ nix log /nix/store/n6xg2icz97gq27ikysmfmp6wfxyr7wvy-node-quassel-webserver-2.2.8.drv 
```

-> error log: https://gist.github.com/d2618cdad8994f6cbb531ec8f2b33782


### Steps to reproduce

```
$ nix-shell -p nodePackages.quassel-webserver
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.5, NixOS, 19.03.git.ac4a5f6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"18.03-18.03.133375.e64482df77b, nixos-18.03-18.03.133375.e64482df77b, nur, unstable-18.03.133375.e64482df77b"`
 - channels(joerg): `"home-manager"`
 - nixpkgs: `/home/joerg/git/nixpkgs`

cc maintainer @uwap

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51614
