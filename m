From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-11-05 -> 0.99.0-unstable-2026-12-16
Date: Thu, 26 Nov 2026 17:23:03 +0000
Message-ID: <593730.patch.27de185f5373@nixpkgs.nixlore.dev>
In-Reply-To: <593730@nixpkgs.nixlore.dev>
References: <593730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593730/commits/27de185f5373770cb8d08d8b39ca3b23ac4bad05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index 0d198f34b51f..ca271590255f 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-11-05";
+  version = "0.99.0-unstable-2026-12-16";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "000d19ed126881c9d853062bf8d7f18d14efed2c";
-    hash = "sha256-7Uf3zvlXn3IkQTMsV/aVSM9NCP/W4zMDQUmeYBrdJr8=";
+    rev = "7a067ca74d5bfe97356eb46d45cb663be2800764";
+    hash = "sha256-dUtmu/hB1EUMLi9FYkuKILhzjXOXvcnp+XVNJiULKAw=";
   };
 
   strictDeps = true;
