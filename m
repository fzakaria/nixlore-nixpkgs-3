From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-magic-link: 0.94 -> 0.100
Date: Thu, 03 Dec 2026 19:20:04 +0000
Message-ID: <597176.patch.7d48ccc44731@nixpkgs.nixlore.dev>
In-Reply-To: <597176@nixpkgs.nixlore.dev>
References: <597176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597176/commits/7d48ccc44731c718c3b90cb985000cf3bfc94075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
index 933be3168fc9..e0aad96dded6 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
@@ -6,13 +6,13 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-magic-link";
-  version = "0.94";
+  version = "0.100";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-magic-link";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qdi66Hnh6u1uQDRCphe23fWzZHl+n8+RTTquShusRoQ=";
+    hash = "sha256-+IXYU2CY0xUusKif9/5jm/f8ujbR5IGVdddyM96zXPo=";
   };
 
   mvnHash = "sha256-DM5ZnE98r+IS78b30BO4pq9gqQAD9po+FPr1MuQES1Q=";
