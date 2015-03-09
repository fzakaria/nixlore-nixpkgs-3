From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable aalib support in mplayer.
Date: Mon, 09 Mar 2015 07:04:01 +0000
Message-ID: <6725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6725
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The performance isn't very good, but I think this is because the aalib expression only has the curses driver, and not the Linux or X11 drivers.

I'll merge this in a couple of days if there aren't any comments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6725
base-commit: c9ec23d55cbf4016f19e0c7f76f2aa5de10b3973
