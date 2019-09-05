From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Thu, 05 Sep 2019 15:47:00 +0000
Message-ID: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #51803. Please see it for earlier discussion. I think all I did was rebase and fix merge conflicts. As requested by @dtzWill.

Works well for me. Connecting and disconnecting via `nmtui` is remarkably faster than with wpa_supplicant (or, at least, without this change and using IWD).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68147
base-commit: 5edb20533d1bfcf002582193459df2150d19769a
