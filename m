From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-themes-standard: Initial expression
Date: Mon, 25 Mar 2013 14:32:22 +0000
Message-ID: <411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request adds the `gnome-themes-standard` expression, which provides the "Adwaita" theme for GTK.

I needed to base this on the `x-updates` branch for GTK+ 3.6.

I was unable to get this to build without manually fudging around with `loaders.cache` for GTK to be able to process both `png` and `svg` files, which feels like a massive hack. Open to suggestions on the correct way to do this!

This is also my first pull request for nixpkgs, so if I've forgotten to do something please let me know and I'll get it fixed. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411
base-commit: 706c9be55599414691a8aaa88215181efbde448a
