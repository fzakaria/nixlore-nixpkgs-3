From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-cooler: Remove
Date: Mon, 13 Jan 2020 15:02:29 +0000
Message-ID: <77625.patch.c26e218fbbc3@nixpkgs.nixlore.dev>
In-Reply-To: <77625@nixpkgs.nixlore.dev>
References: <77625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77625/commits/c26e218fbbc3ede62654da655f6606b11ed053ce
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 2020-01-09, way-cooler is officially dead:

    http://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html

hence, remove the package and the module.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/hardware/opengl.nix             |    6 +-
 nixos/modules/module-list.nix                 |    1 -
 nixos/modules/programs/way-cooler.nix         |   78 -
 .../window-managers/way-cooler/bar.diff       |   37 -
 .../window-managers/way-cooler/crates-io.nix  | 3004 -----------------
 .../window-managers/way-cooler/default.nix    |  113 -
 .../window-managers/way-cooler/way-cooler.nix |  314 --
 .../window-managers/way-cooler/wc-bg.nix      | 1372 --------
 .../window-managers/way-cooler/wc-grab.nix    |  794 -----
 .../window-managers/way-cooler/wc-lock.nix    | 1479 --------
 .../window-managers/way-cooler/wlc.nix        |   39 -
 pkgs/top-level/all-packages.nix               |    2 -
 12 files changed, 3 insertions(+), 7236 deletions(-)
 delete mode 100644 nixos/modules/programs/way-cooler.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/bar.diff
 delete mode 100644 pkgs/applications/window-managers/way-cooler/crates-io.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/default.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/way-cooler.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-bg.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-grab.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-lock.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wlc.nix

[nixlore: this patch is 337010 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/programs/way-cooler.nix b/nixos/modules/programs/way-cooler.nix
diff --git a/pkgs/applications/window-managers/way-cooler/bar.diff b/pkgs/applications/window-managers/way-cooler/bar.diff
diff --git a/pkgs/applications/window-managers/way-cooler/crates-io.nix b/pkgs/applications/window-managers/way-cooler/crates-io.nix
diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
diff --git a/pkgs/applications/window-managers/way-cooler/way-cooler.nix b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-bg.nix b/pkgs/applications/window-managers/way-cooler/wc-bg.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-grab.nix b/pkgs/applications/window-managers/way-cooler/wc-grab.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-lock.nix b/pkgs/applications/window-managers/way-cooler/wc-lock.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wlc.nix b/pkgs/applications/window-managers/way-cooler/wlc.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c26e218fbbc3ede62654da655f6606b11ed053ce.patch
