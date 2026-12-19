From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 3.1.0 -> 3.1.1
Date: Sat, 19 Dec 2026 02:55:36 +0000
Message-ID: <604496.patch.a0238a2cc393@nixpkgs.nixlore.dev>
In-Reply-To: <604496@nixpkgs.nixlore.dev>
References: <604496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604496/commits/a0238a2cc39381b2f6f787d742f186c0e2e9d7e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 3b3928413dfc..702358ded8dc 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chroma";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "alecthomas";
     repo = "chroma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3+5lxxmD5iHLcSNVkO4pq1/ow7fFMZh8TDepl4s6Vs=";
+    hash = "sha256-63ZiAI8u2YTePXKZP5yj07H8w6yhbnGUYdzLUT/xV0o=";
   };
 
-  vendorHash = "sha256-lFzorgwcOLi8HU4ZQ9s4fjEWRn/q5pc+Ai7apAIdOIY=";
+  vendorHash = "sha256-f6kkmr6Wr08yIFXCDr24rQdviZN0PmghoTImiigdSCI=";
 
   modRoot = "./cmd/chroma";
 
