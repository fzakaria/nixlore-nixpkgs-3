From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] firefox: 71.0 -> 72.0 (and other firefox packages as well)
Date: Wed, 08 Jan 2020 18:50:28 +0000
Message-ID: <77331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77331
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This bumps firefox and related package to the lastest version. The NSS update is required by Firefox 72 and accounts for ~8k rebuilds. This might be fine to just hit master instead of going through staging..

###### Things done

- [X] Tested using NixOS VM test
- [X] made @fpletz test it :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77331
base-commit: a3c8a81e2da30fc5d7f274807766238169ad5849
