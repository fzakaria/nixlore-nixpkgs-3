From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-daemon's Preferences window does not appear
Date: Thu, 09 Nov 2017 20:55:07 +0000
Message-ID: <31454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31454
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ibus-daemon`'s "Preferences" window does not appear.

### Steps to reproduce

Start `ibus-daemon`. Right click the system tray icon, click "Preferences". Nothing appears.

This started somewhere between e0771a241092deb0a09341607adf0f24c749c037 (works) and ba22ad45fef4cef2c180895ce1af4333d286be16 (doesn't work).

This is on a plain X server + XMonad setup.

## Technical details

* System: NixOS 18.03.git.cfafd6f (Impala)
* Nix version: 1.12pre5663_c7af84ce
* Nixpkgs version: 17.09 release
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31454
