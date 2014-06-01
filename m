From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sublime3: fix plugin_host
Date: Sun, 01 Jun 2014 16:00:53 +0000
Message-ID: <2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2804
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, plugins don't work.

Also move the binaries in their own package, so it doesn't pollute the
profile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2804
base-commit: eb8a3315109e16e193f7ca07fcd6d05d507a1b06
