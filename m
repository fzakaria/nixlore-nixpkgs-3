From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.aioesphomeapi: 2.0.1 -> 2.2.0
Date: Sun, 15 Sep 2019 15:27:24 +0000
Message-ID: <68848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68848
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The old version is incompatible with the currently packaged version of home-assistant:
```
Unable to import esphome: cannot import name 'HomeassistantServiceCall' from 'aioesphomeapi'
```
https://github.com/esphome/aioesphomeapi/commits/v2.2.0
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] tested with personal esphome setup

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68848
base-commit: c6469ebd8585b71eea8386cd631a7f1b89e24c15
