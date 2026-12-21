From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zziplib: 0.13.80 -> 0.13.81
Date: Mon, 21 Dec 2026 00:42:37 +0000
Message-ID: <605282.patch.081296d89d7f@nixpkgs.nixlore.dev>
In-Reply-To: <605282@nixpkgs.nixlore.dev>
References: <605282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605282/commits/081296d89d7f58ebca81ed77f12019aedb3c74d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zziplib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zz/zziplib/package.nix b/pkgs/by-name/zz/zziplib/package.nix
index a1279a798f70..de98ecfeb68c 100644
--- a/pkgs/by-name/zz/zziplib/package.nix
+++ b/pkgs/by-name/zz/zziplib/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zziplib";
-  version = "0.13.80";
+  version = "0.13.81";
 
   src = fetchFromGitHub {
     owner = "gdraheim";
     repo = "zziplib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vvPcQBRk1iIPNk5qI7N0Nv9JWndVfFH6oGxyr9ZIt0g=";
+    hash = "sha256-utTK6M+kjg6S53dNEVmWHyUKd9hvRZLT3H/9monHOOA=";
   };
 
   nativeBuildInputs = [
