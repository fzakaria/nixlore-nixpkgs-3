From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: allow dots in submodule names
Date: Sat, 15 Nov 2014 18:45:20 +0000
Message-ID: <4994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4994
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `nix-prefetch-git` does not retrieve sub-modules that have a dot in theirs names.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4994
base-commit: dc626a9f5cbaffcc74fb7dd8b46675ad99abad81
