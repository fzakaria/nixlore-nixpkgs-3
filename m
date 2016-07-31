From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5 test isn't enabled for nixpkgs-unstable
Date: Sun, 31 Jul 2016 05:45:51 +0000
Message-ID: <17393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17393
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried to run KDE5. I've recently updated nixpkgs-unstable channel and got the following error:

```
building Nix...
building the system configuration...
error: attribute ‘phonon-backend-gstreamer’ missing, at /nix/store/m1dmjkbbqhq14jwk892pn0mn2q845hf7-nixos-16.09pre87618.2fa9bd5/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/kde5.nix:151:9
(use ‘--show-trace’ to show detailed location information)
```
## Technical details
- System: 16.09pre87618.2fa9bd5 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17393
