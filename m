From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Mon, 26 May 2014 08:31:27 +0000
Message-ID: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, it will run 24 hours after the last run finished.

Breaking API: the services.locate.period option is replaced by
services.locate.hours.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2758
base-commit: b0234f216ccf71013daf8e4e8b8bcfc4044d36cf
