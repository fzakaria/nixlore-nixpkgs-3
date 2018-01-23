From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "clang-{4,5}: prefer python3, much friendlier for cross"
Date: Tue, 23 Jan 2018 15:13:27 +0000
Message-ID: <34193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34193
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#34178

This will almost certainly (I can't look now) kill the darwin stdenv unless more thought goes into it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34193
base-commit: 7bb18a9a90368179d246652602aaadb8e16841a2
