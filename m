From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printing with java applications does not work (cups)
Date: Sat, 20 Aug 2016 20:55:03 +0000
Message-ID: <17876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17876
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using print functionality in any java application. Clicking on print will result in a dialog saying "No print service found". This is likely because java cannot find cups.
### Steps to reproduce

Attempt to print using any java application.
e.g.
1. `$ nix-env -i geogebra`
2. `$ geogebra`
3. Using the menu: `File->Print Preview`
4. Click on `Print`
## Technical details
- System: 16.09pre88185.52a875f (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88185.52a875f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17876
