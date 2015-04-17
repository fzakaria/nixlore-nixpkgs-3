From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex: add support for managing plugins via Nix
Date: Fri, 17 Apr 2015 21:29:03 +0000
Message-ID: <7434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7434
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added support for managing Plex Media Server plugins via Nix. This is done via an "extraPlugins" configuration option which takes a list of paths to plugin bundles, which are then symlinked into Plex's plugin directory when the service is started.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7434
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
