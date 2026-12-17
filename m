From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] analog: 6.0.18 -> 6.0.20
Date: Thu, 17 Dec 2026 23:05:40 +0000
Message-ID: <603989.patch.57de23c3c418@nixpkgs.nixlore.dev>
In-Reply-To: <603989@nixpkgs.nixlore.dev>
References: <603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603989/commits/57de23c3c41879e185126c871942c252964c705a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/analog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
index 1fe5fc0d2662..5599e64745be 100644
--- a/pkgs/by-name/an/analog/package.nix
+++ b/pkgs/by-name/an/analog/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "analog";
-  version = "6.0.18";
+  version = "6.0.20";
 
   src = fetchFromGitHub {
     owner = "c-amie";
     repo = "analog-ce";
     tag = finalAttrs.version;
-    hash = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
+    hash = "sha256-U9gvnra9B8VP5ckbr72uunpM3vJ9g3F8gAHp/4RUlBI=";
   };
 
   buildInputs = [
