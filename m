From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Thu, 23 Jan 2014 19:09:36 +0000
Message-ID: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because alternative shells like Zsh are almost non-functional unless
"enabled", it doesn't make sense to try setting them as default just
because they are enabled.

In other words, for Bash and Zsh, this decouples "enabled" (i.e., "usable")
from "default."

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1576
base-commit: 862ac34bdd2c6092801597b63a5310de871e73b3
