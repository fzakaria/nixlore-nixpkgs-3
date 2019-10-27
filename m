From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Sun, 27 Oct 2019 22:05:38 +0000
Message-ID: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Incorporating feedback from #71714 this will mark Firefox on stable as insecure as it seems the consensus is that updating NSS/sqlite/… for Firefox isn't worth the costs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72126
base-commit: 1475cc7c73001cb8a6ffb280c7e852ff45dbb78c
