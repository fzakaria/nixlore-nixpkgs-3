From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Ren'Py visual novel engine
Date: Sun, 09 Jun 2013 04:51:13 +0000
Message-ID: <604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set RENPY_LESS_UPDATES to disable splash screen,
which use subprocess and do not inherit parent's PYTHONPATH.

Work fine with Katawa Shoujo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604
base-commit: dc54358ce9c8e63afd0f9f7c0703ebf4158d44ba
