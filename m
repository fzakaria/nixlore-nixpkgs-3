From: "brettlyons" <brettlyons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove vimPlugins.notational-fzf-vim
Date: Tue, 25 Feb 2020 20:56:29 +0000
Message-ID: <81054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81054
X-GitHub-Login: brettlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vimPlugins.notational-fzf-vim as it is in nixos-unstable currently doesn't build.  This PR removes it.

This plugin requires two patches to the plugin to set up a hardcoded search path for what is a more limited version of a duplicated feature that vimPlugins.fzf-vim already has available.

I became aware of that after i made these commits and pr's, so, reverting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81054
base-commit: da5e340f74b1bdc0e0283f468b7cf8c027cc1a9d
