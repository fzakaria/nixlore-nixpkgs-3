From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document nixos/virtualisation/docker-image.nix
Date: Thu, 16 Jan 2020 11:34:56 +0000
Message-ID: <77816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77816
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-image.nix
I only stumbled by accident on this file while looking for the profile `docker-image.nix`.This file explains in its comments how to run a NixOS-based docker image.

Please move the explanation to the NixOS manual.


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
-nixos/modules/virtualisation/docker-image.nix
-manual
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77816
