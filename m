From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: 2026.8.9.2 -> 2026.12.11.1
Date: Sun, 18 Oct 2026 19:30:31 +0000
Message-ID: <575725.patch.9b412fa5942a@nixpkgs.nixlore.dev>
In-Reply-To: <575725@nixpkgs.nixlore.dev>
References: <575725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575725/commits/9b412fa5942aff2e5feaacfaa6bd7d48a795c46d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018193031.VjUyVU7X7F8dBG6zp5ne57zOmxd6R89ynpf9QmHl9Ro@z>

---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 6534a99cfc44..c11b17d3e302 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.8.9.2";
+  version = "2026.12.11.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "df7e730de58cc3ef2f1415a0dc2eeda842d39167";
-    hash = "sha256-nMG94EZMvLOA1ob0RRNCaE0Ks4d4l9O4aHO1ZYM0q5E=";
+    rev = "e403e60f283a9da0ef7307a916f623f0ab7b192c";
+    hash = "sha256-4a5ACI9ECkKTFTJOWZ3U0haSof1ZOouAD25zHI/at7Y=";
   };
 
   propagatedBuildInputs = with python3Packages; [
