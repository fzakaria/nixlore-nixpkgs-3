From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphite-web: Fix webapp content path
Date: Fri, 30 May 2014 12:31:35 +0000
Message-ID: <2795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2795
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WEBAPP_DIR pointed to the python lib directory so webapp assets were not found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2795
base-commit: a44fbeeaa4a154a62c1eb1cd1990a0c7ea3b91a5
