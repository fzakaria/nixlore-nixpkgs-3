From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gogs: init at v0.9.97
Date: Sat, 08 Oct 2016 16:15:46 +0000
Message-ID: <19361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated #13566 to the latest release and improved the code a bit.

Tested:
- [x] repository mirroring
- [x] SSH authentication
- [x] `.tar.gz` downloads
- [x] PAM _disabled_
- [x] MySQL/Postgres setup
- [ ] fresh install

cc @valeriangalliat @kamilchm @yorickvP

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19361
base-commit: badd367e3269b734933ea902a7b3bac92079f686
