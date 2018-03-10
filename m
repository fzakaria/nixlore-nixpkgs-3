From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current trunk 3ab34a0 doesn't build due to gusb
Date: Sat, 10 Mar 2018 10:25:03 +0000
Message-ID: <36741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36741
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to nixos-rebuild on current trunk 3ab34a0 or 14464b1 results in the following error: https://gist.github.com/Mounium/e699d6205bb469d66532c5229c102123  , it does build on hydra so I don't know what part of my configuration.nix could be the problem (also, why does it start to build it in the first place), there is nothing unusual in it, I tried disabling some settings that may cause the problem like nixUnstable package, but they don't solve the problem.

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.09.git.bea585c (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: 3ab34a0 or 14464b1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36741
