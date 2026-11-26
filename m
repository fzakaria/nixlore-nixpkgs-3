From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-11-05 -> 0.99.0-unstable-2026-12-29
Date: Thu, 26 Nov 2026 17:23:03 +0000
Message-ID: <593730.patch.65fb8cc1895c@nixpkgs.nixlore.dev>
In-Reply-To: <593730@nixpkgs.nixlore.dev>
References: <593730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593730/commits/65fb8cc1895cb3fd94e561b1e52497791ec79a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index 0d198f34b51f..69a3d791bbb8 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-11-05";
+  version = "0.99.0-unstable-2026-12-29";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "000d19ed126881c9d853062bf8d7f18d14efed2c";
-    hash = "sha256-7Uf3zvlXn3IkQTMsV/aVSM9NCP/W4zMDQUmeYBrdJr8=";
+    rev = "822bf62f0010e7d29dfaf59326ec2c3b3590a19b";
+    hash = "sha256-/H/MbznQ/1nVuaeT7RR0wOCpSWfm5K0EY3lvFA74HBs=";
   };
 
   strictDeps = true;
