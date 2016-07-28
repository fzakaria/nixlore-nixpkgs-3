From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/firewall: Refactor rpfilter, allow DHCPv4
Date: Thu, 28 Jul 2016 00:19:34 +0000
Message-ID: <17325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17325
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new chain in the raw table for reverse path filtering and optional logging. A rule to allow serving DHCPv4 was also added as it is commonly needed and poses no security risk even when no DHCPv4 server is running.

Fixes #10101.

cc @domenkozar @rasendubi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17325
base-commit: 2ef1c6bbbbd3d04f59f15384530af0009eb08167
