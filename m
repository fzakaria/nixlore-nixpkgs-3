From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: 2.17.0 -> 2.17.1
Date: Mon, 28 Dec 2026 01:33:43 +0000
Message-ID: <608290.patch.2f186b4d25e7@nixpkgs.nixlore.dev>
In-Reply-To: <608290@nixpkgs.nixlore.dev>
References: <608290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608290/commits/2f186b4d25e7c93e5283b3bdd47ccf8c99777817
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-resume/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
index edc47586bdc7..a810b10339b9 100644
--- a/pkgs/by-name/fa/fast-resume/package.nix
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fast-resume";
-  version = "2.17.0";
+  version = "2.17.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angristan";
     repo = "fast-resume";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ghZTbo1sniEdsBPDBJUOQ8tUIzTDhq7SleqRxmRDWYo=";
+    hash = "sha256-AOI1buXwFw3iNMfO9oSnaRMQ3fEr6kbTJ6we0aGYV7Q=";
   };
 
-  cargoHash = "sha256-qikgcGhL/DYUYWI2dqulk8qAL0jzkwKCetLLsvYANB4=";
+  cargoHash = "sha256-4n5kokFHB4nsiEvRC6OWxN+501R+agRJ6INRe0wtBOA=";
 
   nativeBuildInputs = [
     pkg-config
