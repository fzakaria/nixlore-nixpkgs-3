From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linkwarden: add karaolidis to maintainers
Date: Mon, 21 Dec 2026 13:05:07 +0000
Message-ID: <605521.patch.96a9f244fff6@nixpkgs.nixlore.dev>
In-Reply-To: <605521@nixpkgs.nixlore.dev>
References: <605521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605521/commits/96a9f244fff677f5118fc106a2ae280f239b66c6
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/by-name/li/linkwarden/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 6a8511bc694b..512db22ed80d 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -227,7 +227,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages, articles, and more...";
     homepage = "https://linkwarden.app/";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jvanbruegge ];
+    maintainers = with lib.maintainers; [
+      jvanbruegge
+      karaolidis
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
