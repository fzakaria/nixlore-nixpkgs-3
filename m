From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "environment.noXlibs: do not pull gobject-introspection"
Date: Sun, 01 Dec 2019 01:09:20 +0000
Message-ID: <74760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introspection has nothing to do with GNOME

Reverts NixOS/nixpkgs#74715

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74760
base-commit: 75c88b57f90bd4320502c46dddcdbff97dc82fe9
