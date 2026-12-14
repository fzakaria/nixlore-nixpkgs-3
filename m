From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softflowd: 1.1.1 -> 2.0.0
Date: Mon, 14 Dec 2026 06:19:13 +0000
Message-ID: <602208.patch.d99d397e6100@nixpkgs.nixlore.dev>
In-Reply-To: <602208@nixpkgs.nixlore.dev>
References: <602208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602208/commits/d99d397e61005ecb936a48023b27ab97c9f06a17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softflowd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
index 658717151141..1254da1e43e4 100644
--- a/pkgs/by-name/so/softflowd/package.nix
+++ b/pkgs/by-name/so/softflowd/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "softflowd";
-  version = "1.1.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "irino";
     repo = "softflowd";
     tag = "softflowd-v${finalAttrs.version}";
-    hash = "sha256-qWHwkXT1Lw8fe9nELaMB6EzAnNxsDvxiLWH3AacVZeA=";
+    hash = "sha256-5N517GO+SDwpZlGS/dSfomergVxuunErfyzJkCNr1Ac=";
   };
 
   nativeBuildInputs = [
