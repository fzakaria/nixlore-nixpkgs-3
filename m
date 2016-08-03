From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: po-mode for Emacs is not installed with gettext
Date: Wed, 03 Aug 2016 02:08:16 +0000
Message-ID: <17466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17466
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GNU gettext contains `.el` files defining the `po-mode` used to edit `.po` files in Emacs. These are not installed to `share/emacs/site-lisp`.

Quick fix: https://github.com/michalrus/dotfiles/commit/9eec8965715e95e72c77d4dfe34a30ed3fa5f59b
### Steps to reproduce
1. Add gettext to system packages.
2. Run emacs.
3. Try loading `po-mode`. It doesn’t exist.
## Technical details
- System: 16.09pre87839.99f63b4 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17466
