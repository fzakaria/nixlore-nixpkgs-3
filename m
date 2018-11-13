From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No such interface 'org.freedesktop.DisplayManager.AccountsService
Date: Tue, 13 Nov 2018 22:16:43 +0000
Message-ID: <50330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50330
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@jtojnar thought he had fixed the following issue in #45059, but that's not accurate.

After a reboot of a 18.09 system, I see in `journalctl -xe`:

> lightdm[5227]: Error updating user /org/freedesktop/Accounts/User<XXXX>: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: No such interface 'org.freedesktop.DisplayManager.AccountsService'

### Steps to reproduce
Unknown, but enabling lightdm is relevant.

## Technical details
Channel `nixos-18.09`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50330
