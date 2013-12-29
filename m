From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] services.redshift: Enable auto-restart
Date: Sun, 29 Dec 2013 16:48:33 +0000
Message-ID: <1425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1425
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redshift service stops working after some time (the program exits
after some hours/days). It looks like these exits are related to calls
to xrandr (for multiple displays) or suspend-to-ram.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1425
base-commit: e9ec56a59613dc42876db19989fa8d7f77902afa
