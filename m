From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.NotebookNavigator-nvim: fix deprecated hydra.nvim hint.border option
Date: Fri, 01 Jan 2027 22:04:46 +0000
Message-ID: <610317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610317
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch `hint.border` -> `hint.float_opts.border` for `nvimtools/hydra.nvim` compatibility (`vimPlugins.hydra-nvim`).

Upstream:
- https://github.com/GCBallesteros/NotebookNavigator.nvim/issues/50
- https://github.com/GCBallesteros/NotebookNavigator.nvim/pull/63

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610317
base-commit: 651cbd1ea1094e0a8f2a46fbf2512c436de01682
