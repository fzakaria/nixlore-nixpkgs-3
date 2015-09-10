From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/deluge: restart daemon if it's stopped from GUI
Date: Thu, 10 Sep 2015 22:47:32 +0000
Message-ID: <9782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9782
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we control daemon with systemd and run it system-wise (e.g. on a server), we don't want to be able to stop it from GUI ("Quit & shutdown daemon" option); if we want to stop it, it should be done properly though systemd.

Someone might find this feature useful though, so I'd like to put this for discussion for some time.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9782
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
