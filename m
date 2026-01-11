From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] stalwart_1.spam-filter: 3.0.5 -> 3.0.7
Date: Sun, 11 Jan 2026 05:17:37 +0000
Message-ID: <478929.patch.5f27bb09fb57@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5f27bb09fb574879e39e231f348c60541ba63ab4
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.5...v3.0.7
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.7
---
 pkgs/by-name/st/stalwart_1/spam-filter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/spam-filter.nix b/pkgs/by-name/st/stalwart_1/spam-filter.nix
index 4ac69691d362..1025cd314fd7 100644
--- a/pkgs/by-name/st/stalwart_1/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_1/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.5";
+  version = "3.0.7";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uIcO0VX1c0UfKlqk0Q4dUpm+RIaYcr1xpPSx7SQZcIY=";
+    hash = "sha256-KDuAD76GLbsbhzGhuvwpkrSVoLmuzIA6afW46au0aTc=";
   };
 
   __structuredAttrs = true;
