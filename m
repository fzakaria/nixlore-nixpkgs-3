From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure size: guile depends on gcc
Date: Mon, 13 Feb 2017 20:36:33 +0000
Message-ID: <22757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22757
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Guile depends on libtool (via propagated-native-build-inputs) and libtool depends on gcc, and I don't think this is necessary. Not sure which link is wrong though. FWIW guile doesn't depend on libtool on debian.

Version 16.09.1650.d2cd8a0 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22757
