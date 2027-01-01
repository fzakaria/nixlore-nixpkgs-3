From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] goshs: 2.1.9 -> 2.2.0
Date: Fri, 01 Jan 2027 23:23:38 +0000
Message-ID: <610352.patch.33497ca3beb6@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/33497ca3beb6f1cbf79e029a16fc36a3e1fc9106
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goshs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index 1ec9eebfa763..be43138095c3 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "2.1.9";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "goshs-labs";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btfpsPPZyqzs+UkBDT5moOflvN+2eBFWWvpPVPYM0i4=";
+    hash = "sha256-ne55PGrSkmPaogcrwxnIOF6tY0Wst8vawwPR6uu8tTM=";
   };
 
-  vendorHash = "sha256-ygqRXxPD5gpaZU9xkQVo5bnLDOOIDw73kY0pCjxkhAM=";
+  vendorHash = "sha256-vQSkof1JqQWlNIyFQ6J9LuosVL60a9PlzihuBJ/lLXM=";
 
   patches = [
     # No upstream fix yet; remove when updating to a release that uses goldmark 1.7.17 or later.
