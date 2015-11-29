From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-scripts: Split into multiple derivations
Date: Sun, 29 Nov 2015 17:00:27 +0000
Message-ID: <11349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11349
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to e.g. only install nix-prefetch-git and not the
others.

Closes #7399.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11349
base-commit: 3c05019af6a774d4073bc37aa9b08ce8edf439ef
