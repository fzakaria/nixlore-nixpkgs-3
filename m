From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Refactoring vim plugins again:
Date: Tue, 02 Dec 2014 23:41:42 +0000
Message-ID: <5212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5212
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- sort automatcially generated vim derivations
- move the plugins to be derived by VAM into its own file: vim-plugin-names
- rename vimrc into vimUtils moving all common code into it
  so that it is possible to use it within ~/.nixpkgs/config.nix
- Moving all important documentation into vimUtils
- provide vimPlugins.recreate to provide a bin/vim-\* command
  writing updated derivations into its buffer

Note: VAM's repository's nix.vim also got some fixes/improvements

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5212
base-commit: 1f49c1cef7d72ca81a8169708c054ace14618e30
