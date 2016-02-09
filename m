From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql service: don't use su
Date: Tue, 09 Feb 2016 23:22:36 +0000
Message-ID: <12910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12910
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids need for `su` in PostgreSQL service, instead moving some initialization to a startup script (which is called with `postgres` as user).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12910
base-commit: 4dacb1116a34962e3a767059551ba1af77723d75
