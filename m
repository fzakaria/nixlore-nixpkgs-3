From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.vim-slime-cells: init at 0-unstable-2022-11-17
Date: Mon, 28 Dec 2026 13:33:32 +0000
Message-ID: <608485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608485
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133332.YTWR83zOlcevgS2j6m0WQOXgWgekyHcty2QUfI-RoQs@z>

## Things done

Adds [vim-slime-cells](https://github.com/Klafyvel/vim-slime-cells), a companion to `vim-slime` that enhances its cell feature (cell-aware sending for REPLs, derived from vim-slime's `SlimeSendCell`).

- Generated entry via `vim-plugins-updater add "Klafyvel/vim-slime-cells"`.
- `dependencies` override: the plugin extends `vim-slime` and is unusable without it.
- Pure Vimscript (no Lua modules); last upstream revision is from 2022 but it is stable and pinned against vim-slime's stable interface.

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.vim-slime-cells`
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608485
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
