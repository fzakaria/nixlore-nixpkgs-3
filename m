From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flower-card: 2026.12.0 -> 2026.12.1
Date: Wed, 16 Dec 2026 00:35:39 +0000
Message-ID: <603011.patch.6346e3ff827b@nixpkgs.nixlore.dev>
In-Reply-To: <603011@nixpkgs.nixlore.dev>
References: <603011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603011/commits/6346e3ff827be0a4d24219a42add6e412ca69fc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/flower-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
index 2c587c40a6bb..7d84cbb2bdd9 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flower-card";
-  version = "2026.12.0";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     owner = "olen";
     repo = "lovelace-flower-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KZX9cb5+Kbt38w6Rqw4y2Qpr1lADuk/19UNGMhVlOJs=";
+    hash = "sha256-5WY5mGbUoHI9cQDqSCRf+3Ll3GiMHkbxzE6VlcOyJJM=";
   };
 
-  npmDepsHash = "sha256-FUmFHmIlmAE/6PT7iFFQotEMdYEvjQ7UE5Ig4+xo3Lc=";
+  npmDepsHash = "sha256-ziw/igD0bWuS9yKiKAgdFnvp7ApxSh0E+y5ZI4jbdd4=";
 
   installPhase = ''
     runHook preInstall
