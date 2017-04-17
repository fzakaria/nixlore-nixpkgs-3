From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broadcom_sta broken because of wrong patch SHA
Date: Mon, 17 Apr 2017 14:13:45 +0000
Message-ID: <24968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24968
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
broadcom-sta cannot be build - I guess the patch was changed and last time this was fixed via
https://github.com/NixOS/nixpkgs/pull/20412

### Steps to reproduce
Build nixos with
```
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
```


## Technical details

* System: 17.09pre104936.b0d07aa894 (Hummingbird)
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre105622.f0fac3b578

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24968
