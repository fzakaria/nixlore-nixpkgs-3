From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtubedr: 2.10.8 -> 2.11.0
Date: Fri, 25 Dec 2026 19:22:57 +0000
Message-ID: <607349.patch.06c7aa621c74@nixpkgs.nixlore.dev>
In-Reply-To: <607349@nixpkgs.nixlore.dev>
References: <607349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607349/commits/06c7aa621c74877b046376768cd7f8950cc82037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtubedr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/youtubedr/package.nix b/pkgs/by-name/yo/youtubedr/package.nix
index 0a7c80ff139f..ffb593227170 100644
--- a/pkgs/by-name/yo/youtubedr/package.nix
+++ b/pkgs/by-name/yo/youtubedr/package.nix
@@ -35,13 +35,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "youtubedr";
-  version = "2.10.8";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "kkdai";
     repo = "youtube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CPB+rNpqYoaopgAOhMsS8jVgPgEa1KnHFequnQcNjts=";
+    hash = "sha256-6TVE0Lf/DccIwBqio+ExDWtjbmsj1c4fZQsbUpgCpgY=";
   };
 
   __structuredAttrs = true;
