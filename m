From: "fredlebel" <fredlebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses doesn't add headers under .nix-profile/include
Date: Wed, 19 Jul 2017 02:37:09 +0000
Message-ID: <27483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27483
X-GitHub-Login: fredlebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I install ncurses, I would expect the headers under `.nix-profile/include`.  I seem to recall it behaving that way in the past.

### Steps to reproduce
1. `nix-env -i ncurses`
2. Look under `.nix-profile/include`.

Would expect to see headers related to ncurses.

## Technical details

* System: NixOS: `17.03`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `17.03.1264.9ed5dbafe3`
* Sandboxing enabled: `false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27483
