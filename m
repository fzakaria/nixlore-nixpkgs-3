From: "Anachron" <Anachron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move key-binder, bars, compositors and alike out of window-managers
Date: Thu, 01 Sep 2016 08:33:37 +0000
Message-ID: <18180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18180
X-GitHub-Login: Anachron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

sxhkd is a keybinding-manager, not a window-manager. A window-manager can use this key-binder to manage its functions, but does not depend on it.

compton is a compositor, not a window-manager. Lemonbar, yabar and dzen2 are bars to display information, not required to be bound to window-managers and don't depend on any.

I suggest to put these applications in a new folder like compositors, bars, key-binder and alike.
### Steps to reproduce
- none
## Technical details
- none

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18180
