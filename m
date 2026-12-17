From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.105.0 -> 1.0.0
Date: Thu, 17 Dec 2026 14:36:02 +0000
Message-ID: <603794.patch.325a6c1d88ab@nixpkgs.nixlore.dev>
In-Reply-To: <603794@nixpkgs.nixlore.dev>
References: <603794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603794/commits/325a6c1d88ab99538f7c85f21171325f21429170
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 82c87b50c616..c1595ce633dd 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "0.105.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rkYolu6p66JTBSeb29oPeiu7M4+IAyO6p1sF1rDzrOc=";
+    hash = "sha256-WKKrlJgNKlQKR2Z3tD1A3vF1s3Wx6YwywNa6pwGPzvc=";
   };
 
-  vendorHash = "sha256-oZKSOOmLFaqvq/IVP6kXqRbSiZ0dLDyDhVdW3adl/eE=";
+  vendorHash = "sha256-V/F6aH04Kgvp9r6cvKjy4ght6ocDhk2zsgpvUL176iM=";
 
   ldflags = [
     "-s"
