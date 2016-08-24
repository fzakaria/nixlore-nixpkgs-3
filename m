From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshot-qt icons do not appear
Date: Wed, 24 Aug 2016 16:18:36 +0000
Message-ID: <17964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17964
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The play/stop/etc. icons on openshot don't show up for. @tohl, do they show up for you?

This renders the app unsable:

![image](https://cloud.githubusercontent.com/assets/3359345/17938614/94429b04-6a1e-11e6-8f0b-db73f62177fd.png)
### Steps to reproduce

`nix-build '<nixpks>' -A openshot-qt && ./result/bin/openshot-qt`

I've tried adding `wrapGAppsHook` & `gnome3.adwaita-icon-theme` without success.
## Technical details
- Nixpkgs version: 99cb230

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17964
