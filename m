From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] fix: Update SSPL license to unfree
Date: Tue, 25 Feb 2020 14:34:23 +0000
Message-ID: <81027.patch.f95a4e4b3c1d@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/f95a4e4b3c1df84a09105b9801738b7eee2398a4
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d2668a3d85f0..e37eb57cff97 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -653,6 +653,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     shortName = "SSPL";
     fullName = "Server Side Public License";
     url = https://www.mongodb.com/licensing/server-side-public-license;
+    free = false;
   };
 
   tcltk = spdx {
