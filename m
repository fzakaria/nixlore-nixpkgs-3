From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surge-xt: 1.4.0 -> 1.4.2
Date: Mon, 28 Dec 2026 20:13:14 +0000
Message-ID: <608645.patch.af2132c844d6@nixpkgs.nixlore.dev>
In-Reply-To: <608645@nixpkgs.nixlore.dev>
References: <608645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608645/commits/af2132c844d63d01c4bc1332964b0d1ce4322160
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-xt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
index ea282230ec9f..f0b9b12f8085 100644
--- a/pkgs/by-name/su/surge-xt/package.nix
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surge-xt";
-  version = "1.4.0";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "surge";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-GKLsEdFmX8UfMTIYxjkLxvgWYozof5y8dNmN/M0QkxQ=";
+    hash = "sha256-ouILLJaKigaMK6Yx3crfUBPb2GR5xc3nG0flc03zgnw=";
   };
 
   postPatch = ''
