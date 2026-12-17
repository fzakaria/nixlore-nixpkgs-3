From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool: A77 -> 0.40.0
Date: Thu, 17 Dec 2026 02:33:15 +0000
Message-ID: <603488.patch.13bb569620e3@nixpkgs.nixlore.dev>
In-Reply-To: <603488@nixpkgs.nixlore.dev>
References: <603488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603488/commits/13bb569620e3062056e2224112e8e45236d33993
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/new-engine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
index 8a091045c58e..a894d4f5373c 100644
--- a/pkgs/tools/system/uefitool/new-engine.nix
+++ b/pkgs/tools/system/uefitool/new-engine.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uefitool";
-  version = "A77";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "LongSoft";
     repo = "uefitool";
     tag = finalAttrs.version;
-    hash = "sha256-7Kax+W+6DrmmXH9yDT3m+9FAocmwHAHWRUNo/rr2lp4=";
+    hash = "sha256-N9bpKjh2AH6OfzEnMLRI/MDSllyAEkg210EcN3jIqzA=";
   };
 
   buildInputs = [ qt6.qtbase ];
