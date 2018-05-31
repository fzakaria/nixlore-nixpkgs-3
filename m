From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "itstool: 2.0.2 -> 2.0.4"
Date: Thu, 31 May 2018 22:06:15 +0000
Message-ID: <41339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#37028

There is an upstream bug https://github.com/itstool/itstool/issues/17, breaking gnome, gnumeric and others.

cc @matthewbauer @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41339
base-commit: 5d61168461b6e5a3e50473f3cd64f222f6686b43
