From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: depmod could not open directory /lib/modules/4.13.3
Date: Thu, 05 Oct 2017 23:36:04 +0000
Message-ID: <30142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30142
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ sudo depmod
depmod: ERROR: could not open directory /lib/modules/4.13.3: No such file or directory
depmod: FATAL: could not search modules: No such file or directory
```

I'm not sure if the issue is that depmod is available, or that depmod is somehow misconfigured.

### Steps to reproduce

Run `sudo depmod` on NixOs.

## Technical details

* System: 17.09pre-git (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "d9dabb0e66c651cf5ad2dd8b15f5811afea49a0e"; # release-17.09 on 2017-09-25
* Sandboxing enabled: false 

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30142
