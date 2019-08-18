From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Epic Games Store not working in Lutris
Date: Sun, 18 Aug 2019 16:27:37 +0000
Message-ID: <66838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

First it doesn't install properly without excluding wine from lutris package
Second it doesn't run after install, it just crash with no useful info in console

https://lutris.net/games/epic-games-store/

### Steps to reproduce



## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66838
