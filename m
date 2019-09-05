From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-kernel: HID_BATTERY_STRENGTH=yes
Date: Thu, 05 Sep 2019 15:49:23 +0000
Message-ID: <68149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68149
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed #68143 by enabling HID_BATTERY_STRENGTH. See the issue and linked reddit thread for more details.

I'm still building my system right now, so I'm not sure if this is good to go yet. Also, I'd like feedback on if there's a better place to add this line.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68149
base-commit: e5dece4cbffc4d9859ef90d1489a16cfe52821a9
