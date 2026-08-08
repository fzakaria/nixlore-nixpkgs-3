From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/45] crowdsec: 1.8.2 -> 1.8.3
Date: Sat, 08 Aug 2026 19:58:29 +0000
Message-ID: <550583.patch.e4b296cbe58a@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/e4b296cbe58a07c560011128411371ceb306fdbc
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crowdsec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
index b6dcac36b949..8d0d7acac6b6 100644
--- a/pkgs/by-name/cr/crowdsec/package.nix
+++ b/pkgs/by-name/cr/crowdsec/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crowdsec";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "crowdsecurity";
     repo = "crowdsec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KFwsU2JVqdsEUUamjaTg0gCeAIgLwZBxACoMM4624Dg=";
+    hash = "sha256-4x6rkZ+1RR2/vWj90I6TmYlKQYY85tbJvkw9K78ACo0=";
   };
 
-  vendorHash = "sha256-XAPB2KZAyAv7PGBtMxEbVaRzmDrjc9mwe9lpQV4Cem4=";
+  vendorHash = "sha256-YCRb8GsjOICEDjC2S+o5mF+PMdLiW02kp8L0HsHoVaw=";
 
   nativeBuildInputs = [
     installShellFiles
