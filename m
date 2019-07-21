From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WiFi/Internet stops working without a disconnect (networkmanager)
Date: Sun, 21 Jul 2019 11:54:30 +0000
Message-ID: <65220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65220
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Well, here I am filing another one of these handwavey reports. On the one hand, hopefully I'm alone. On the other hand, hopefully I'm not.

I am repeatedly having issues, with a diverse variety of wifi spots.

1. Connection is fine (use `nmtui`)
2. Connection is fine for some amount of time (maybe 15 minutes, a few hours, etc)
3. Internet stops working entirely. `nmtui` thinks we're still happily connected
4. Reconnect manually (`nmcli c up <bssid>`)
5. Goto #2.

No idea what's going on. At this point, my setup is mostly just stock use of networkmanager.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65220
