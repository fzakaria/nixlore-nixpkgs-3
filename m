From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouser: 3.7.4 -> 3.7.5
Date: Thu, 31 Dec 2026 01:56:05 +0000
Message-ID: <609679.patch.9851d4aa5a89@nixpkgs.nixlore.dev>
In-Reply-To: <609679@nixpkgs.nixlore.dev>
References: <609679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609679/commits/9851d4aa5a89989d38431465ed096d85053ce1e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mouser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mouser/package.nix b/pkgs/by-name/mo/mouser/package.nix
index c8fa9f37fa47..d5b9205acee5 100644
--- a/pkgs/by-name/mo/mouser/package.nix
+++ b/pkgs/by-name/mo/mouser/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mouser";
-  version = "3.7.4";
+  version = "3.7.5";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "TomBadash";
     repo = "Mouser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ZbUYzqBHMvS4+2RvwRH4RqHKucwKLP2f954WaZAYGc=";
+    hash = "sha256-SK81ActYHcpoyxh18PWX4FFzGyrnoLf8fmM2ld0WOvU=";
   };
 
   nativeBuildInputs = [
