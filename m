From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Wed, 15 Apr 2020 17:48:03 +0000
Message-ID: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, we can use StateDirectory instead of a tmpfile rule.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85317
base-commit: 832dc4a0432bd57e398cfe1c5f148eb8157902f8
