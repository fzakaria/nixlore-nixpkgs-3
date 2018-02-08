From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R help.start() fails with 'invalid browser name, check options("browser").'
Date: Thu, 08 Feb 2018 18:40:27 +0000
Message-ID: <34748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34748
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ R

R version 3.4.3 (2017-11-30) -- "Kite-Eating Tree"
Copyright (C) 2017 The R Foundation for Statistical Computing
Platform: x86_64-pc-linux-gnu (64-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

> help.start()
Error in help.start() : invalid browser name, check options("browser").
> options("browser")
$browser
[1] ""

```

## Technical details

    $ nix-shell -p nix-info --run "nix-info -m" -I nixpkgs=/home/mmchenry/git/nixos/nixpkgs
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03.git.52d3c7d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-16.09pre78848.9549257"`
 - channels(mmchenry): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

(most recent upstream commit is f59a0f7f)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34748
