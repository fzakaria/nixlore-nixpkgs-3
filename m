From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Remove buildbot_8 and certain dependencies
Date: Thu, 01 Sep 2016 14:39:23 +0000
Message-ID: <18192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We now have a newer version and the older version didn't work anymore
anyway because it depended on sqlalchemy7 which was itself broken,
because it depended on an older version of sqlite.

cc @nand0p @copumpkin @lancelotsix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18192
base-commit: 96a3bf6cea1afc41b10518fd9fbaaeb6d8c0082f
