From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `start display-manager' doesn't work while booting NixOS iso
Date: Wed, 29 Jun 2016 13:04:27 +0000
Message-ID: <16596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16596
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When booting from a NixOS iso, the message

> Type `start display-manager' to start the graphical user interface

is displayed on the screen. Howerver, `start display-manager` doesn't work (the command `start` doesn't exist). The message should instead say `systemctl start display-manager`.
## Technical details
- System: channels/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16596
