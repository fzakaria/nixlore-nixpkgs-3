From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.75.2 -> 0.77.2
Date: Tue, 29 Dec 2026 11:43:30 +0000
Message-ID: <608895.patch.0fa82f695a4f@nixpkgs.nixlore.dev>
In-Reply-To: <608895@nixpkgs.nixlore.dev>
References: <608895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608895/commits/0fa82f695a4fd6cb1581d3b405263ff161ba60d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-space-program/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 0b6687c1ab09..9a54892ba09a 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.75.2";
+  version = "0.77.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fEATKIM65qYSR7ODNd6eq5kY8ZH3ADWXSyLbkGTXdcE=";
+    hash = "sha256-Dzc7/ON3jpihSgcQTqa4ylLdqnm4D4vBQTyHRLhmEpE=";
   };
 
-  vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
+  vendorHash = "sha256-E38bkMuBZlmBpl1shEVsJs+LaMTDhanRLyTIMLZlpdM=";
 
   ldflags = [
     "-X github.com/jasonfen/terminal-space-program/internal/version.Version=${finalAttrs.version}"
