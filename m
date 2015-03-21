From: "mstrm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Alsa: add alsa-tools, add option to load firmware on boot
Date: Sat, 21 Mar 2015 17:51:37 +0000
Message-ID: <6922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6922
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firmware in alsa-firmware won't get loaded unless the firmware path is added to hardware.firmware (at least this is what I had to do for my rme hdsp card), so I added an option for it. I also added alsa-tools and pyalsa.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6922
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
