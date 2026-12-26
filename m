From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: 2026.12.11.1 -> 2026.12.22.1
Date: Sat, 26 Dec 2026 14:50:13 +0000
Message-ID: <607661.patch.826b4c65951b@nixpkgs.nixlore.dev>
In-Reply-To: <607661@nixpkgs.nixlore.dev>
References: <607661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607661/commits/826b4c65951bfe0c58a77ac29f4a055d4554b546
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index c11b17d3e302..ce4fdbdc874c 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.12.11.1";
+  version = "2026.12.22.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "e403e60f283a9da0ef7307a916f623f0ab7b192c";
-    hash = "sha256-4a5ACI9ECkKTFTJOWZ3U0haSof1ZOouAD25zHI/at7Y=";
+    rev = "3049dc984a70ecd98bfd0f397279279165c1da20";
+    hash = "sha256-MEM7/jj8oNKV6v9kEsOCPf9ruFdotsB+3Qr6aZLAjkg=";
   };
 
   propagatedBuildInputs = with python3Packages; [
