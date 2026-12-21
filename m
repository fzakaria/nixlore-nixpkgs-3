From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcap-ros2-support: 0.6.0 -> 0.7.0
Date: Mon, 21 Dec 2026 13:12:16 +0000
Message-ID: <605525.patch.816aaf09b169@nixpkgs.nixlore.dev>
In-Reply-To: <605525@nixpkgs.nixlore.dev>
References: <605525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605525/commits/816aaf09b1692ba544e69d981f0b6d9756c8808c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcap-ros2-support/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
index 52a72b57c259..c51d27ff4cc2 100644
--- a/pkgs/development/python-modules/mcap-ros2-support/default.nix
+++ b/pkgs/development/python-modules/mcap-ros2-support/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcap-ros2-support";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "foxglove";
     repo = "mcap";
     tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
-    hash = "sha256-mQyZ5cvaYXutYWfU/EdxA2LbmYzZEXDd0glyKq1r+o4=";
+    hash = "sha256-l7xJTZiy+cw0eBWyobQTwUvEaxr0RdoFhJ97ae+VUpo=";
     fetchLFS = true;
     sparseCheckout = [
       "python/mcap-ros2-support"
