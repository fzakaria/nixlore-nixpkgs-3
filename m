From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samba: Fix path to krb5kdc
Date: Fri, 10 Apr 2020 23:19:02 +0000
Message-ID: <84951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84951
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is supposed to be the path to the krb5 executable.
Otherwise you'll get something like:

`/nix/store/39g2c748b1y2ja98m1g9jwdg8xhzdzfi-krb5-1.17: Failed to exec child - Permission denied`

cc @Izorkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84951
base-commit: 5bca1a7664f1769678b2dd8ad0976581a86cda0a
