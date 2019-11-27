From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gmic-qt: try to use gmic from Nix
Date: Wed, 27 Nov 2019 21:37:36 +0000
Message-ID: <74375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Instead of re-building gmic every time we build one of gmic-qt plug-ins.

Upstream PR: https://github.com/c-koi/gmic-qt/pull/81

Blocked by this header clustershag: https://framagit.org/dtschump/gmic/issues/5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74375
base-commit: 0ee0489d42e6f0df5991113caee6feae97bca057
