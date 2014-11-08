From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump poppler to 0.28.1 & remove outdated patches.
Date: Sat, 08 Nov 2014 14:45:37 +0000
Message-ID: <4892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4892
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone please double-check the removal of the patches doesn't cause any rendering issues before merging? The patches were necessary for Poppler to use subpixel-rendering on the Qt4-target but don't apply anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4892
base-commit: cf4a976ced81749a46cf848315fde12ccb79dc2c
