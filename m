From: "danieroux" <danieroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs24: Let -nox be a whole lot less X than it was
Date: Sun, 01 Sep 2013 14:37:22 +0000
Message-ID: <897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/897
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--with-x-toolkit=no still wants to -lX11 when checking for ncurses

---
GitHub: https://github.com/NixOS/nixpkgs/pull/897
base-commit: 8a9999e2bb37d06562e0fdd8fd73583a521b7e7c
