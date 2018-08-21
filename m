From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/testing/minimal-kernel does not build
Date: Tue, 21 Aug 2018 09:53:11 +0000
Message-ID: <45427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45427
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/testing/minimal-kernel.nix

kernel configuration does not build

### Steps to reproduce

set that to your nixos config and try to build it:

```
building Nix...
building the system configuration...
error: anonymous function at pkgs/os-specific/linux/kernel/generic.nix:9:1 called without required argument 'buildPackages'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45427
