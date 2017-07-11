From: "239" <239@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opera/vivaldi: crash on "save link/image as..."
Date: Tue, 11 Jul 2017 11:45:10 +0000
Message-ID: <27299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27299
X-GitHub-Login: 239
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Vivaldi crashes when saving resources but it works fine if browser is started from terminal.
Same behavior with Opera 46 (gtk3), no issue with version 45 (gtk2).

### Steps to reproduce
Right-click -> "Save link/image as..."

## Technical details
* System: NixOS: 17.03
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1458.057f89b934
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27299
