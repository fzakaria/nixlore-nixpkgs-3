From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] man-db love
Date: Sun, 30 Aug 2015 14:02:11 +0000
Message-ID: <9554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9554
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default configuration did not work at all for me, so decided to do a clean implementation. The biggest change is that it now uses the default man-db.conf rather than a non-existent /etc/man-db.conf. Also `doCheck` has been enabled.

Stole the runtime dependency tricks from Guix (are we allowed to say that word?). Eventually I think man-db should become default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9554
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
