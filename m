From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 14:56:19 +0000
Message-ID: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Infinality patches were enabled by default, but they enabled patent-encumbered code (subpixel rendering).

I have also added myself as maintainer, since noone else was listed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2020
base-commit: 84fba566f148543f06255e447225fae554b6a2c2
