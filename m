From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiopulse: adjust changelog url
Date: Mon, 21 Dec 2026 18:28:30 +0000
Message-ID: <605639.patch.7a6d6f9b5e27@nixpkgs.nixlore.dev>
In-Reply-To: <605639@nixpkgs.nixlore.dev>
References: <605639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605639/commits/7a6d6f9b5e2727f51267653f90d9a3dc7089c5f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopulse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index 1fd230cc3761..0d7bd6376bd0 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
       binary protocol to issues commands to the Pulse Hub.
     '';
     homepage = "https://github.com/atmurray/aiopulse";
-    changelog = "https://github.com/atmurray/aiopulse/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/atmurray/aiopulse/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
