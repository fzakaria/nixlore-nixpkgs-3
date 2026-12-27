From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 7.5.1 -> 7.5.3
Date: Sun, 27 Dec 2026 20:36:35 +0000
Message-ID: <608208.patch.6a1cc997ffba@nixpkgs.nixlore.dev>
In-Reply-To: <608208@nixpkgs.nixlore.dev>
References: <608208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608208/commits/6a1cc997ffba66978a2d4705ff54fd69f4527ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 1b04629b54a2..024e5bfe32bf 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -26,14 +26,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
-  version = "7.5.1";
+  version = "7.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = finalAttrs.version;
-    hash = "sha256-11XHhb7uwygcCIPV1mQydMtj4mXnjtzxxd+JNftHx7w=";
+    hash = "sha256-h4RlEWlg1tF0xszm+YqFG49k72OUks6B5aXEYrcf8qs=";
   };
 
   nativeBuildInputs = [
