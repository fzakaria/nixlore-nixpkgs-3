From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] traitor: 0.0.14 -> 1.0.0
Date: Sat, 19 Dec 2026 09:39:11 +0000
Message-ID: <604580.patch.81b1c0584575@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/81b1c05845754db5d88f2aa04943f056af89a7db
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traitor/package.nix b/pkgs/by-name/tr/traitor/package.nix
index 9abfc1c258a6..3a316aaa1c95 100644
--- a/pkgs/by-name/tr/traitor/package.nix
+++ b/pkgs/by-name/tr/traitor/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "traitor";
-  version = "0.0.14";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "liamg";
     repo = "traitor";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-LQfKdjZaTm5z8DUt6He/RJHbOUCUwP3CV3Fyt5rJIfU=";
+    sha256 = "sha256-qL8dP+FFmO9sLGUHDhsZq3l3AI0TsWIyRCqEC7Ccz9k=";
   };
 
   vendorHash = null;
