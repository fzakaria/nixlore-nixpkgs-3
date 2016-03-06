From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running kde5 applications without kde as desktop manager
Date: Sun, 06 Mar 2016 14:09:16 +0000
Message-ID: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux 4.4.4 / `x86_64 GNU/Linux`
- System: `16.09pre78286.0bf8a1a (Emu)`
- Nix version: `1.11.2`
## Describe your issue here

e.g. running `kile` or `dolphin` causes this error:
`couldn't create slave: "Keine Verbindung zu klauncher: The name org.kde.klauncher5 was not provided by any .service files"`.
Running `okular` works fine.
Moreover the icons don't work (see #11556).
### Steps to reproduce
1. Don't use kde as desktop maneger (`desktopManager.kde5.enable = false;`) and
2. install `kde5.kile` or `kde5.dolphin`
3. run `kile` or `dolphin`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13715
