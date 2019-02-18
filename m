From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qt511.qtwebkit: fix on darwin
Date: Mon, 18 Feb 2019 03:54:38 +0000
Message-ID: <55983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55983
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt511.qtwebkit` is currently broken on darwin. This also prevents `qt5.full` from building #55892

###### Things done

* [x] `qt59.qtwebkit` builds
* [x] `qt511.qtwebkit` builds
* [ ] Tested

cc @alyssais who fixed `qt59.qtwebkit` earlier

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55983
base-commit: 55757a0d44d11c051648ce03ecfb8881ff4e4dc5
