From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't update nixos to latest nixos-unstable (at least gdm doesn't start)
Date: Mon, 30 May 2016 09:34:52 +0000
Message-ID: <15824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15824
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When updating my system to latest nixos-unstable, I can't reboot. This might be related to recent update from systemd 229 to 230.
### Steps to reproduce
- update nixpkgs to b7c38c7909f6acc4b3de449d419a26aa85eee483 (current channels/nixos-unstable)
- run `sudo nixos-rebuild boot`
- reboot

gdm doesn't start

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15824
