From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim crashes and also kills xterm
Date: Thu, 21 Jul 2016 19:02:28 +0000
Message-ID: <17158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17158
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mutt crashes when replying to an email (I use neovim as editor, but neovim itself doesn't crash).
### Steps to reproduce

Install mutt 1.6.2 and neovim 0.1.4, reply to an email with these.
## Technical details
- System: 16.09pre86979.d458029 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre86979.d458029"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17158
