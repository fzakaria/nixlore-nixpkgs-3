From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx service: reload instead of restart
Date: Thu, 30 Mar 2017 16:54:25 +0000
Message-ID: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the nginx daemon is reloaded for zero downtime.

If the package changes, nginx needs to be restarted instead because the integrated on the fly upgrade does not work.

Fixes #15906.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24476
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
