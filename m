From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lenovo Ideapad Z510 doesn't resume after suspend
Date: Tue, 06 Sep 2016 10:33:42 +0000
Message-ID: <18356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18356
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Lenovo Ideapad Z510 doesn't resume after suspend.
### Steps to reproduce

Close the laptop lid. Open it - system becomes unresponsive

I can type text, I can switch with Ctrl-{F1,F6}, but the only reaction from system is printing keystrokes to screen. Last line in `journalctl` is "systemd-sleep: suspend". I have to do hard reset to recover from this state.

Config is pretty minimal, system is fresh after nixos-install.
## Technical details
- System: pre 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18356
