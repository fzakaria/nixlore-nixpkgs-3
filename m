From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: 1.7.4-unstable-2025-10-01 -> 1.7.4-unstable-2026-04-25
Date: Mon, 21 Dec 2026 06:11:53 +0000
Message-ID: <605355.patch.dfabb9495a28@nixpkgs.nixlore.dev>
In-Reply-To: <605355@nixpkgs.nixlore.dev>
References: <605355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605355/commits/dfabb9495a2853581fa909a20300d1de7f3ae736
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
index 20b56495e345..28690a3b8bf2 100644
--- a/pkgs/by-name/rc/rc/package.nix
+++ b/pkgs/by-name/rc/rc/package.nix
@@ -33,13 +33,13 @@ assert (lineEditingLibrary == "readline") -> readlineSupport;
 assert (lineEditingLibrary == "editline") -> editlineSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "rc";
-  version = "1.7.4-unstable-2025-10-01";
+  version = "1.7.4-unstable-2026-04-25";
 
   src = fetchFromGitHub {
     owner = "rakitzis";
     repo = "rc";
-    rev = "2bab312ea11cb77d2654a731357842971c0b5d18";
-    hash = "sha256-ViyO3i7P2RU5HZvbenANOT1WTF7JCLexeqeHPUT8PCQ=";
+    rev = "418fa950edc3584d7be01c8cb982c39c933bee93";
+    hash = "sha256-1O3OxapXlAmfOX266U2RyjqvRvHU8Sn0JJvKy8wZVDU=";
   };
 
   outputs = [
