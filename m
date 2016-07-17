From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The latest qjackctrl segfaults on launch.
Date: Sun, 17 Jul 2016 02:47:22 +0000
Message-ID: <17027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17027
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As soon as you run it, qjackctl 0.4.2 segfaults.
0.4.0 built with the same NixOS does not have this issue.
## Technical details
- System: 16.09.git.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85931.125ffff"

ping @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17027
