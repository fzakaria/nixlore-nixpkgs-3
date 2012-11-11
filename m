From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Python rsvg pull request (was #115)
Date: Sun, 11 Nov 2012 17:23:15 +0000
Message-ID: <186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add python-rsvg and key-mon, which uses python-rsvg.

See the discussion "Python bindings to librsvg or gnome-desktop" on the mailing list and #115 for further details.

This only adds functionality so it shouldn't break anything, it will however cause a lot of rebuilding and I haven't tested that everything will be rebuilt successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186
base-commit: fbd58e20b55b6de0398099c8131b7fc44d5cdff8
