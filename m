From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: fix udev rules file
Date: Tue, 15 Dec 2015 15:12:20 +0000
Message-ID: <11744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11744
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes hardcoded paths in udev rules file. I don't know what would the effect be, I've noticed this accidentially while fixing https://github.com/NixOS/nixpkgs/pull/11743. NM seems working correctly, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11744
base-commit: 83a8e8e4ef535c10e5e1059bcb5a5498e68ecc3c
