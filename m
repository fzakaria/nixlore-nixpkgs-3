From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KWin does not load decoration or cursor theme at first start
Date: Sat, 16 Jul 2016 11:53:43 +0000
Message-ID: <17009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17009
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The first time KWin is started, it does not load the Breeze cursor theme or window decoration. Instead, it falls back to the classic cursors and Plastik decoration. The cursor theme and decoration appear correctly after they are selected in System Settings, but this does not provide a good experience for new installations.
### Steps to reproduce

Start KDE in a new VM or as a user that has never run KDE before.
## Technical details
- System: NixOS
- Nix version: 1.12pre4523_3b81b26
- Nixpkgs version: 9fc0347c9335f2b6ee62e098e44a00641b65b589

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17009
