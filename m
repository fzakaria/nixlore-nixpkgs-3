From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] gnome 3 progress
Date: Thu, 21 Feb 2013 21:47:28 +0000
Message-ID: <331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I cleaned and ported most of my gnome3-related work.

It's currently rebased and tested against x-updates. The only important change affecting other packages should be major gtk3 update. Probably doesn't depend on anything in x-updates.

Pre-announced in #296, kind-of fixes the #247 question.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/331
base-commit: ed740f4c95e5b806623198db1ee674adbf083c31
