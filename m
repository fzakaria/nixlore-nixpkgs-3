From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvetui: 1.4.6 -> 1.4.7
Date: Sun, 27 Dec 2026 16:45:38 +0000
Message-ID: <608128.patch.04c99651fb9e@nixpkgs.nixlore.dev>
In-Reply-To: <608128@nixpkgs.nixlore.dev>
References: <608128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608128/commits/04c99651fb9e796ee21628b8af091af78882fedb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvetui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pv/pvetui/package.nix b/pkgs/by-name/pv/pvetui/package.nix
index 94acf1ffae60..9f6f49610814 100644
--- a/pkgs/by-name/pv/pvetui/package.nix
+++ b/pkgs/by-name/pv/pvetui/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pvetui";
-  version = "1.4.6";
+  version = "1.4.7";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "devnullvoid";
     repo = "pvetui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FW1UDh9k+fmvECRkSDhcYdCuEe4cC1cBXqb2S2laVEw=";
+    hash = "sha256-0Ml8s608O6aWVLJ88GnCDArh2pmMc4SuSfb+LiOaYCg=";
   };
 
-  vendorHash = "sha256-ZnOmBBt8gDFh8Lg70GQz6VUT+MrdCHXY81wfccEP2Lk=";
+  vendorHash = "sha256-JjmEwMDPLT/FkFHwrm1M9P7D5M85ayBYL1iY/n22BAM=";
 
   subPackages = [ "cmd/pvetui" ];
 
