From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qbittorrent-api: 2026.11.0 -> 2026.12.1
Date: Sat, 26 Dec 2026 12:44:56 +0000
Message-ID: <607628.patch.5015a391e35a@nixpkgs.nixlore.dev>
In-Reply-To: <607628@nixpkgs.nixlore.dev>
References: <607628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607628/commits/5015a391e35a655453ac550b5c06df700c6fa188
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qbittorrent-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qbittorrent-api/default.nix b/pkgs/development/python-modules/qbittorrent-api/default.nix
index a92fb76fb0b6..15dbbac5aaf9 100644
--- a/pkgs/development/python-modules/qbittorrent-api/default.nix
+++ b/pkgs/development/python-modules/qbittorrent-api/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "qbittorrent-api";
-  version = "2026.11.0";
+  version = "2026.12.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "qbittorrent_api";
     inherit version;
-    hash = "sha256-3KByc9QLjKsTkyDOA/BsfIefgTWeJXj4nrkac22/FNg=";
+    hash = "sha256-p4bJnx5jHA569DSke1brtJvmX/zU+BMTxDqXWpZNGrk=";
   };
 
   build-system = [
