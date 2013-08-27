From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fcron: Disable checks for root{name,group} and others.
Date: Tue, 27 Aug 2013 20:23:25 +0000
Message-ID: <878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/878
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building fcron. It was complaining it couldn't check root's
user name and the suggested flag (--with-rootname) didn't do anything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/878
base-commit: bed5514a6e8f1ae9776dfff71001e8d09a8ea36a
