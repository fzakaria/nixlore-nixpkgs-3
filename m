From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazaar: error build
Date: Tue, 31 Jul 2018 13:00:52 +0000
Message-ID: <44260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44260
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
error - 
```
trying https://bazaar.launchpad.net/~brz/brz/trunk/revision/6754
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7810    0  7810    0     0   6929      0 --:--:--  0:00:01 --:--:--  6929
error: Normalized patch '/tmp/nix-build-CVE-2017-14176.patch.drv-0/0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73' is empty (while the fetched file was not)!
```
full output error - https://pastebin.com/pFxEfAkx

### Steps to reproduce
Clear cache
nix build -f ~/nixpkgs-unstable bazzar


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.09pre147750.94cbb8e3cd6"`
 - channels(lf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44260
