From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Wed, 25 Sep 2013 18:08:57 +0000
Message-ID: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes YouCompleteMe to work with latest vim.

I also removed dependency on MarcWeber's nix-repository-manager used for updating, because i don't think it's good to depend on somebody's private repos.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1012
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
