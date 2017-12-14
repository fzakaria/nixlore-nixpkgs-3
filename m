From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-viewer: Upgrade to version 6
Date: Thu, 14 Dec 2017 08:20:09 +0000
Message-ID: <32658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32658
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
virt-viewer version 6 is out for a month now and adds many features.
Please update the package to version 6.
There also seems to be a bug in version 5 regarding audio passthrough via spice, which only occours in virt-viewer and not in spicy or virt-manager.


## Technical details
### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.16, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121925.3eccd0b11d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


### Device details
 - device: `20J6S0DM00 ThinkPad T470p`
 - cpu: `Intel(R) Core(TM) i7-7700HQ CPU @ 2.80GHz`
 - gpu: `Intel Corporation Device 591b (rev 04)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32658
