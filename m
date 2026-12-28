From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.alpha-ascii-nvim: init at 0-unstable-2026-12-04
Date: Mon, 28 Dec 2026 13:34:09 +0000
Message-ID: <608487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608487
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133409.bpM84NHbeSZ8P9j0Ppj1LlynMIXQbngQhwJK6Q9TJAI@z>

## Things done

Adds [alpha-ascii.nvim](https://github.com/nhattVim/alpha-ascii.nvim), a collection of custom ASCII art headers for the [alpha-nvim](https://github.com/nvimdev/alpha-nvim) dashboard.

- Generated entry via `vim-plugins-updater add "nhattVim/alpha-ascii.nvim"`.
- No overrides needed: the plugin is self-contained (all `require`s are its own `alpha_ascii.*` modules); alpha-nvim is only used with it, not required by it.

- Added a NEWS entry? no
- Tested locally? yes — `nix build .#vimPlugins.alpha-ascii-nvim` (neovimRequireCheckHook passes)
- Consecutive build succeeded? yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608487
base-commit: 2a3bc6059cce03a1dfc4e30c7d30df0847238486
