From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool: A77 -> A78
Date: Thu, 17 Dec 2026 02:33:15 +0000
Message-ID: <603488.patch.08eca3b9211a@nixpkgs.nixlore.dev>
In-Reply-To: <603488@nixpkgs.nixlore.dev>
References: <603488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603488/commits/08eca3b9211adbcc5984e31cb3e4b16b33f109a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/new-engine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
index 8a091045c58e..1c813ac1dcdf 100644
--- a/pkgs/tools/system/uefitool/new-engine.nix
+++ b/pkgs/tools/system/uefitool/new-engine.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uefitool";
-  version = "A77";
+  version = "A78";
 
   src = fetchFromGitHub {
     owner = "LongSoft";
     repo = "uefitool";
     tag = finalAttrs.version;
-    hash = "sha256-7Kax+W+6DrmmXH9yDT3m+9FAocmwHAHWRUNo/rr2lp4=";
+    hash = "sha256-3zW9SwncfAU+yrcDfpt7y026yeeJRM/yMut2ijq39Ig=";
   };
 
   buildInputs = [ qt6.qtbase ];
