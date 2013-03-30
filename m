From: "mpashton" <mpashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgrade kicad to stable 20130325
Date: Sat, 30 Mar 2013 19:21:49 +0000
Message-ID: <427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427
X-GitHub-Login: mpashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upgrade kicad to stable 20130325, and kicad library to r220
- have kicad depend on wxGTK29 and cups -- prevents build errors
- changed fetchbzr to export only (only use is for kicad library)
- removed keep-dot-files option from nix-fetch-bzr (only use is for kicad
  library)
- have fetchbzr and nix-fetch-bzr ignore SSL certificates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427
base-commit: 98ba667094f3395cd0e4999693541285ed5e0478
