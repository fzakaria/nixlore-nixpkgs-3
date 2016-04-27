From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.betamax does not build on lastest unstable channel release
Date: Wed, 27 Apr 2016 15:38:02 +0000
Message-ID: <15030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15030
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`python3Packages.betamax` does not build on latest unstable channel release, so an update is not possible.
### Steps to reproduce

``` bash
git checkout 7465bcd67a2177c63adeec66398b1b581260b31e
nix-build -A python3Packages.betamax
```
## Technical details
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15030
