From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-zsh-completions package and module support
Date: Wed, 25 Nov 2015 00:21:15 +0000
Message-ID: <11251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11251
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Adds a package for nix-zsh-completions
2. Configures zsh's fpath to include completions installed through Nix packages
3. Adds an enableCompletion option ZSH module

I set up the enableCompletion option to also pull in the nix-zsh-completions package, under the assumption that anyone using completions on NixOS is probably interested in completions for the Nix utilities as well. If anyone doesn't like this, feel free to let me know and I'll remove that line, and people will have to add nix-zsh-completions to their `systemPackages` manually.

@jagajaga @offlinehacker @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11251
base-commit: 6610fd532973f8d6c63e2f70f63370b980ca9502
