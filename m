From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] fix: Semicolon for sspl license
Date: Tue, 25 Feb 2020 14:34:21 +0000
Message-ID: <81027.patch.8cf4673995b8@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/8cf4673995b8d215a63b6c2f38634460b18e763f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 2e2abff949be..d2668a3d85f0 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -652,7 +652,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
   sspl = {
     shortName = "SSPL";
     fullName = "Server Side Public License";
-    url = https://www.mongodb.com/licensing/server-side-public-license
+    url = https://www.mongodb.com/licensing/server-side-public-license;
   };
 
   tcltk = spdx {
