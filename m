From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/49] way-cooler: 0.6.2 -> 0.8.0
Date: Mon, 05 Feb 2018 05:17:26 +0000
Message-ID: <34609.patch.810a19bab31e@nixpkgs.nixlore.dev>
In-Reply-To: <34609@nixpkgs.nixlore.dev>
References: <34609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34609/commits/810a19bab31eb78b2b78f7dc293dda4171b6ee54
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/way-cooler/default.nix    |   53 +-
 .../window-managers/way-cooler/way-cooler.nix | 2780 +++++++++++------
 .../window-managers/way-cooler/wc-bg.nix      | 2321 ++++++++------
 .../window-managers/way-cooler/wc-grab.nix    | 1343 ++++----
 .../window-managers/way-cooler/wc-lock.nix    | 2091 +++++++++----
 .../rust/default-crate-overrides.nix          |   26 +-
 6 files changed, 5530 insertions(+), 3084 deletions(-)

[nixlore: this patch is 449755 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
diff --git a/pkgs/applications/window-managers/way-cooler/way-cooler.nix b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-bg.nix b/pkgs/applications/window-managers/way-cooler/wc-bg.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-grab.nix b/pkgs/applications/window-managers/way-cooler/wc-grab.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-lock.nix b/pkgs/applications/window-managers/way-cooler/wc-lock.nix
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/810a19bab31eb78b2b78f7dc293dda4171b6ee54.patch
