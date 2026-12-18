From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2026.10.22 -> 2026.12.18
Date: Fri, 18 Dec 2026 19:54:45 +0000
Message-ID: <604373.patch.94d6fc8d1acf@nixpkgs.nixlore.dev>
In-Reply-To: <604373@nixpkgs.nixlore.dev>
References: <604373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604373/commits/94d6fc8d1acf3e579cd86608d149fedd209ed586
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/principia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index 6eb474d618a7..d1b2c29128e8 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2026.10.22";
+  version = "2026.12.18";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     tag = finalAttrs.version;
-    hash = "sha256-ccx8jyHoxOa7GZQHsmV3JfazHsRpCcbz/vU9S4RHn3A=";
+    hash = "sha256-1sSGy3FKzM4jrpoUclisp2w9O61xAQzCfx0zkj4x2yw=";
   };
 
   nativeBuildInputs = [
