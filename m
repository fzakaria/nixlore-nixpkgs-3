From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netmaker-full: 1.8.0 -> 1.8.5
Date: Wed, 23 Dec 2026 19:57:03 +0000
Message-ID: <606597.patch.c3cc78df5b8c@nixpkgs.nixlore.dev>
In-Reply-To: <606597@nixpkgs.nixlore.dev>
References: <606597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606597/commits/c3cc78df5b8c95f7e2fbdda9503771964148383b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/netmaker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index 72665cbb3c26..0b9c4865cf57 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -17,16 +17,16 @@
 
 buildGoModule rec {
   pname = "netmaker";
-  version = "1.8.0";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "gravitl";
     repo = "netmaker";
     rev = "v${version}";
-    hash = "sha256-V7FmflwUMSGS/QDkt68LopGzafFQlWwnvLyBj2qqDGM=";
+    hash = "sha256-dyZldtxChdVx1zTRVmjzXF2NSDBqlJ1rD6A9eqevFEM=";
   };
 
-  vendorHash = "sha256-Srgbr83/i/7YG6KOgTP0pBeS8J98AmzSCiqtVXHwHg0=";
+  vendorHash = "sha256-4Sf8lXvUSj1t4Y/eR3EAh6z8w+H4osD3AuTbiQGpnLw=";
 
   inherit subPackages;
 
