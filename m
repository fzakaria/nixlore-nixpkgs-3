From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.impersonation-notice: 1.2.5 -> 1.6.1
Date: Fri, 01 Jan 2027 21:44:14 +0000
Message-ID: <610308.patch.1586679da684@nixpkgs.nixlore.dev>
In-Reply-To: <610308@nixpkgs.nixlore.dev>
References: <610308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610308/commits/1586679da684f9c80d936365f05ed644b875dbf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..d331ad9920d0 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -128,10 +128,10 @@ in
   });
   impersonation-notice = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-impersonation-notice";
-    version = "1.2.5";
+    version = "1.6.1";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/impersonation-notice/${finalAttrs.version}";
-      hash = "sha256-BuE+51gOAMFAsfrRK8O+1SNJ2G/L1NQ9WBYZZq7tlko=";
+      hash = "sha256-YtFzMU1co034+jfcp9lq667mPpjLVNq32/ArHhvpmzo=";
       extension = "zip";
       stripRoot = false;
     };
