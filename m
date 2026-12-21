From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.6.5 -> 2.6.6
Date: Mon, 21 Dec 2026 20:27:54 +0000
Message-ID: <605695.patch.c4c675e1ef48@nixpkgs.nixlore.dev>
In-Reply-To: <605695@nixpkgs.nixlore.dev>
References: <605695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605695/commits/c4c675e1ef489689ddbf364d835ee288daadc7a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 967367d3e1ad..b65695a00db3 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -30,13 +30,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.6.5";
+  version = "2.6.6";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-KBe8JXKuhn5jMlKEDnZgvWcZXdnxgx2k+pIwcDdQDRw=";
+    hash = "sha256-nOlDv4WB3d+ZQPojCzRbCOijxFWH8ZBi2C46HzMxLN8=";
   };
 
   postPatch = ''
