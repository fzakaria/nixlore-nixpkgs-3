From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openblas: updates and other maintenance
Date: Fri, 29 Aug 2014 15:09:44 +0000
Message-ID: <3860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3860
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates openblas to version 0.2.11, but retains versions 0.2.2 and 0.2.10, as julia is pinned to those versions. The `openblas` attribute points to the latest, though. I also added the config option `openblas.preferLocalBuild`, so those of us who prefer a locally-optimized build can get that instead. If you want to override the autodetected target, you can set `openblas.target`. Finally, I added myself as maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3860
base-commit: ac73fbcda96d01b26c3be3eb87d718d5e9a0ef73
