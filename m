From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma widget installer needs GPG
Date: Thu, 12 Nov 2015 00:17:36 +0000
Message-ID: <10979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10979
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using KDE4 on NixOS 15.09:
- Right-click on the desktop
- "Add Widgets..."
- "Get new widgets"
- "Download New Plasma Widgets"
- Install any widget

Error:

> Cannot start gpg and retrieve the available keys. Make sure that gpg is installed, otherwise verification of downloaded resources will not be possible.

![2015-11-11t16 12 14-0800](https://cloud.githubusercontent.com/assets/399718/11107095/3f6845f0-888f-11e5-8743-fa83d4d18a2a.png)

A missing build dependency?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10979
