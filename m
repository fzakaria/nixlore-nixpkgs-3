From: "BenSchZA" <BenSchZA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] nixos/jupyter: Fix documentation example for `jupyter.kernels`
Date: Tue, 26 Feb 2019 16:18:42 +0000
Message-ID: <56413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56413
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The environment variable loading fails when using the example for `kernels` config, due to incorrect syntax. The error being something along the lines of `path not found`. The same is true for the loading of the relevant icons from path.

This change is a simple update of the service documentation.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56413
base-commit: e52396ce2c046014314749dc77f695f5c9d8eb47
