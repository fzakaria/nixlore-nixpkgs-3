From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 09:02:57 +0000
Message-ID: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the MELPA package `2048-game` looks like Emacs version `2048-game-20151026.1433` to Nix once the `emacs-` prefix is added. This has undesirable side-effects for our users, because running `nix-env -u` on a profile that has Emacs installed will give you a profile that, well, has no Emacs installed.

Cc: @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12353
