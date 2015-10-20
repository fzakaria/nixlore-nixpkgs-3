From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups-filters: make shell string longer
Date: Tue, 20 Oct 2015 01:42:37 +0000
Message-ID: <10493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10493
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cstring for the shell path is too short for nixos in cups-filters, causing it to be truncated.  This was previously fixed in #5428, but regressed.  This lets me print again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10493
base-commit: 80b1f3378d38c8c9bf7a21d2b5a16519f30314b4
