From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] NixOS /etc/hosts improvements
Date: Mon, 31 Jul 2017 16:36:59 +0000
Message-ID: <27804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27804
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to improve `networking.hosts` so that we have more control over whether to set the canonical hostname or aliases of it.

This was originally discussed in #27105 starting with [this comment](https://github.com/NixOS/nixpkgs/pull/27105#discussion_r130336033).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27804
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
