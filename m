From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] nixos/wpa_supplicant: fix use with multiple interfaces
Date: Sun, 12 Jan 2020 13:23:22 +0000
Message-ID: <77556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77556
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#61931 (backport #77554) 

###### Things done
- [x] Tested on raspberry pi, both with and without an extra USB WiFi adapter
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77556
base-commit: 5dc4d071ffecec62588e3c0f58fc38888f24215a
