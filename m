From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/switch-to-configuration: restart changed socket units
Date: Thu, 21 Nov 2019 16:07:22 +0000
Message-ID: <73871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73871
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The bugfix part of #50340

###### Things done

- [x] Tested via nixos/tests/mpd.nix
- [x] Tested via nixos/tests/systemd-confinement.nix
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc author @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73871
base-commit: b0fa7bc36509cab0fc48029c2efd861c83de4b8e
