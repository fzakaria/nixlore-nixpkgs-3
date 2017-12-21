From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnuplot: mistting lua/tikz terminal
Date: Thu, 21 Dec 2017 12:52:19 +0000
Message-ID: <32941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32941
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Please enable the lua/tikz terminal in gnuplot.

### Steps to reproduce

    $ gnuplot
    
    gnuplot> set term tikz

    Terminal type is now 'unknown'


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2430.ed3b1bc8448"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32941
