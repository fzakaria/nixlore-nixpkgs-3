From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable blocked by failing inkscape on darwin
Date: Tue, 21 Apr 2020 19:59:17 +0000
Message-ID: <85713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85713
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents.
https://hydra.nixos.org/job/nixpkgs/trunk/inkscape.x86_64-darwin
https://hydra.nixos.org/build/116949829

It appears numpy is failing on darwin https://hydra.nixos.org/build/116949583.
cc @jonringer @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85713
