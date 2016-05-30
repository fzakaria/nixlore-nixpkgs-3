From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice tests segfault on x86_64
Date: Mon, 30 May 2016 09:42:50 +0000
Message-ID: <15825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15825
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`libreoffice` gets rebuild on b7c38c7909f6acc4b3de449d419a26aa85eee483 but should be included in the binary substitudes.
### Steps to reproduce

Rebuild system on  b7c38c7909f6acc4b3de449d419a26aa85eee483 (current nixos-unstable as of writing)
- System: 16.09pre84211.d231cdf (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre84456.b7c38c7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15825
