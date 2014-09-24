From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: do not strip regular files from install dir
Date: Wed, 24 Sep 2014 11:52:08 +0000
Message-ID: <4255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4255
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it removes src.zip, while those additional readme and license files won't harm anyone.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4255
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
