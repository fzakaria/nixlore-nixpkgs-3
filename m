From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.geventhttpclient: 1.1.0 -> 1.2.0
Date: Sun, 18 Oct 2015 21:59:12 +0000
Message-ID: <10465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10465
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a potential security vulnerability of it hard-coding SSLv3
https://github.com/gwik/geventhttpclient/issues/55

Affects dulwich, therefor mercurial, rabbitvcs, hg-git, klaus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10465
base-commit: 1145130e9b55667de80b3e34ff1f99a167af0145
