From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: use the correct mysql pidDir
Date: Mon, 07 Sep 2015 20:50:14 +0000
Message-ID: <9701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9701
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mysql uses `/run/mysqld` instead of `/var/run/mysql`.
- if users change the mysql pidDir wordpress doesn't break.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9701
base-commit: 072aa5000fef0c71f589806d6e62e81ce40eef50
