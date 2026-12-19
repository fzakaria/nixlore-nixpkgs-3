From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: 0.48.3 -> 0.49.0
Date: Sat, 19 Dec 2026 13:12:00 +0000
Message-ID: <604651.patch.b2a461e568a3@nixpkgs.nixlore.dev>
In-Reply-To: <604651@nixpkgs.nixlore.dev>
References: <604651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604651/commits/b2a461e568a336cc97cf6d881b5df18f043c3865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 88e720d0b20f..808da0f35b9c 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.48.3";
+  version = "0.49.0";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nxEKqIr4bjzxsM7xMl6wdvgl5TONPkVy+KS2/zh8w+0=";
+    hash = "sha256-5jtuFfvEsyde02cuaEjgWQwEKc3ipvBHnAIgZtpaWl4=";
   };
 
   vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";
