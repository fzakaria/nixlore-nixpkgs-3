From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlie: 1.8.2 -> 1.9.0
Date: Fri, 01 Jan 2027 21:02:14 +0000
Message-ID: <610291.patch.903cf0e7c3f4@nixpkgs.nixlore.dev>
In-Reply-To: <610291@nixpkgs.nixlore.dev>
References: <610291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610291/commits/903cf0e7c3f4107b483e1d5072bfe8a19ebefeb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curlie/package.nix b/pkgs/by-name/cu/curlie/package.nix
index 48e5c64ce826..3d204d413051 100644
--- a/pkgs/by-name/cu/curlie/package.nix
+++ b/pkgs/by-name/cu/curlie/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "curlie";
-  version = "1.8.2";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "rs";
     repo = "curlie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BlpIDik4hkU4c+KCyAmgUURIN362RDQID/qo6Ojp2Ek=";
+    hash = "sha256-758tkHgnmqlFJYOQFlUC4pdjuKnTsDsNQdsj4sD1VTk=";
   };
 
   vendorHash = "sha256-GBccl8V87u26dtrGpHR+rKqRBqX6lq1SBwfsPvj/+44=";
