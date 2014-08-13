From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add "emulateWheel" option for trackpoint configuration
Date: Wed, 13 Aug 2014 10:30:17 +0000
Message-ID: <3558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3558
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option enables scrolling while holding the middle mouse button on a Thinkpad. I've already tested the changes on my X201s / X220  and it works fine.

The configuration comes from [ThinkWiki](http://www.thinkwiki.org/wiki/How_to_configure_the_TrackPoint#Scrolling)

Unfortunately, I couldn't find a way to activate the changes on a running system. So the user has to reboot  the machine (or restart xserver) to make the changes available. The only way to configure `emulateWheel` is through xserver configuration and this config is only read when xserver starts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3558
base-commit: c00ab086d5424b09d8968a25a05119b1d2351536
