From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blueman should have a NixOS module service
Date: Mon, 29 Apr 2019 10:59:45 +0000
Message-ID: <60413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60413
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Blueman package cannot just be used from when installing it from user. It is expected to be an OS level service. See: https://github.com/rycee/home-manager/issues/84

We should have a NixOS module for it: `services.blueman.enable = true;`.

### Steps to reproduce

Try installing blueman using nix-env and then run `blueman-applet`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60413
