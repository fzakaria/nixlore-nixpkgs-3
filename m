From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure size: strongswan depends on GCC
Date: Sat, 27 May 2017 15:49:42 +0000
Message-ID: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This bloats the closure of networkmanager-applet.

## Technical details

- System: 17.03.1203.58e227052d (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1203.58e227052d"
- Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26159
