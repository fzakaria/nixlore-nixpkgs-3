From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openxpki: fix build, use current python3Packages
Date: Tue, 18 Sep 2018 20:06:12 +0000
Message-ID: <46860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46860
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960.

This package depended on obsolete `python34Packages`. Build failed because `python34Packages.pytest` didn't build anymore: https://hydra.nixos.org/build/81209561. Use `python3Packages` instead.

###### Things done

- [x] built in a sandbox on NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46860
base-commit: 5664e64a015354e8b5e3c0cc4e9e7fac0db5f3dc
