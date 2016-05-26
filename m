From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect rendering of `---` in Nixpkgs manual
Date: Thu, 26 May 2016 21:49:53 +0000
Message-ID: <15735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15735
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears that markdown rendering used on http://nixos.org/ and for Github markdown doesn't deal well with `---` which (I suppose) should show up as —
Readthedocs shows it correctly.
This character sequence seems to be used only in Haskell section of nixpkgs docs
### Steps to reproduce

Open http://nixos.org/nixpkgs/manual/#how-to-create-ad-hoc-environments-for-nix-shell or https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.md#how-to-create-ad-hoc-environments-for-nix-shell in the code you'll see `---` while on http://nixpkgs.readthedocs.io/en/latest/reference-guide/haskell.html#how-to-create-ad-hoc-environments-for-nix-shell there are `—`'s in the corresponding places
## Technical details

Not relevant for this issue

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15735
