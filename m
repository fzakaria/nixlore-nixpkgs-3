From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] python3Packages.bandcamp-async-api: update license
Date: Wed, 30 Sep 2026 16:36:36 +0000
Message-ID: <568727.patch.361d5b15b3eb@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/361d5b15b3eb0764a98d26d718a7846980343115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163636.7Gx0DgM_uYoU__25pQCtXcidKlkQ0bjvZs2nrGvAKPE@z>

---
 pkgs/development/python-modules/bandcamp-async-api/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
index f0e9dfd6f047..9ec9569231fd 100644
--- a/pkgs/development/python-modules/bandcamp-async-api/default.nix
+++ b/pkgs/development/python-modules/bandcamp-async-api/default.nix
@@ -40,8 +40,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Modern, asynchronous Python client for the Bandcamp API";
     homepage = "https://github.com/ALERTua/bandcamp_async_api";
-    # https://github.com/ALERTua/bandcamp_async_api/issues/34
-    license = lib.licenses.unfree;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 })
