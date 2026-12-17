From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtwitch: 2.6.3 -> 2.7.0
Date: Thu, 17 Dec 2026 12:58:08 +0000
Message-ID: <603761.patch.f3d16c1f8389@nixpkgs.nixlore.dev>
In-Reply-To: <603761@nixpkgs.nixlore.dev>
References: <603761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603761/commits/f3d16c1f838992ff99a57631bd2b4ba9d383d9d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtwitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index 5ed33e44d2b8..63a42e0d3ddb 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -24,13 +24,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wtwitch";
-  version = "2.6.3";
+  version = "2.7.0";
 
   src = fetchFromCodeberg {
     owner = "krathalan";
     repo = "wtwitch";
     tag = finalAttrs.version;
-    hash = "sha256-2YLBuxGwGkav3zB2qMqM6yRXf7ZLqgULoJV4s5p+hSw=";
+    hash = "sha256-O7cUcB5DJMZh6T2vw8VgUWLsDcXMbgHTPyfxJ5nkA4o=";
   };
 
   # hardcode SCRIPT_NAME because #150841
