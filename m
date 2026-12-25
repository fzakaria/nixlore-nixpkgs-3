From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-discord: 1.4.0 -> 1.4.1
Date: Fri, 25 Dec 2026 20:49:07 +0000
Message-ID: <607380.patch.74e036ebd93c@nixpkgs.nixlore.dev>
In-Reply-To: <607380@nixpkgs.nixlore.dev>
References: <607380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607380/commits/74e036ebd93c6ae46e57f3ffd509d265f0f0cb94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 3d84454b784d..a563be1dd38e 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-discord";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "iForged";
     repo = "keycloak-discord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9+sHdAMyhTioygaa3Jduq5ZwRmGE/zX+fsO5c5gX5A=";
+    hash = "sha256-8e25MStO5nRn5n3zYQIg+evjjish/JiSvUCV0cVrM/w=";
   };
 
-  mvnHash = "sha256-BQ4R9q04KQnE4cPIJWbbCKzg/SSTyKGwZLAgr5wtato=";
+  mvnHash = "sha256-JKgyOTsawuSPKCJgLR1ln3o+AoeBX6tb+nzMZFd4ylE=";
 
   strictDeps = true;
   __structuredAttrs = true;
