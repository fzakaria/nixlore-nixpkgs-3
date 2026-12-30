From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traitor: 1.0.0 -> 1.0.1
Date: Wed, 30 Dec 2026 03:22:36 +0000
Message-ID: <609256.patch.0479dc96f5f8@nixpkgs.nixlore.dev>
In-Reply-To: <609256@nixpkgs.nixlore.dev>
References: <609256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609256/commits/0479dc96f5f8cce050d55dcd68853a13e087cc51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traitor/package.nix b/pkgs/by-name/tr/traitor/package.nix
index 3a316aaa1c95..9a1fe4cb9081 100644
--- a/pkgs/by-name/tr/traitor/package.nix
+++ b/pkgs/by-name/tr/traitor/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "traitor";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "liamg";
     repo = "traitor";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-qL8dP+FFmO9sLGUHDhsZq3l3AI0TsWIyRCqEC7Ccz9k=";
+    sha256 = "sha256-h9KliSMFBg2Cx3hMAnyuSJLvFNUG0AGjEkfWFMgv5cw=";
   };
 
   vendorHash = null;
