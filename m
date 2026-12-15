From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gtfs-station-stop: 0.11.9 -> 0.11.10
Date: Tue, 15 Dec 2026 15:53:20 +0000
Message-ID: <602823.patch.522fd3222bd4@nixpkgs.nixlore.dev>
In-Reply-To: <602823@nixpkgs.nixlore.dev>
References: <602823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602823/commits/522fd3222bd4eff3f9cefb9fabaeaf49508922df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gtfs-station-stop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-station-stop/default.nix b/pkgs/development/python-modules/gtfs-station-stop/default.nix
index 28122425bac5..65ace69326b4 100644
--- a/pkgs/development/python-modules/gtfs-station-stop/default.nix
+++ b/pkgs/development/python-modules/gtfs-station-stop/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gtfs-station-stop";
-  version = "0.11.9";
+  version = "0.11.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "gtfs-station-stop";
     tag = finalAttrs.version;
-    hash = "sha256-wuviPhYFWw1O8mNRXVtr0VfBpoPmSurWaKVK9ELmabs=";
+    hash = "sha256-KglAUgnBbrLbL3xme8f5NhCvJYrnW+5LLcogPO60J+M=";
   };
 
   build-system = [ hatchling ];
