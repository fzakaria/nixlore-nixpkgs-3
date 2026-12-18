From: "Katalin Rebhan" <kat@knifepoint.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] biboumi: 9.0-unstable-2025-10-27 -> 9.0-unstable-2026-10-17
Date: Fri, 18 Dec 2026 23:14:19 +0000
Message-ID: <604441.patch.4c307234a692@nixpkgs.nixlore.dev>
In-Reply-To: <604441@nixpkgs.nixlore.dev>
References: <604441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604441/commits/4c307234a6926f0392b5a968406c4e68163762b8
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biboumi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biboumi/package.nix b/pkgs/by-name/bi/biboumi/package.nix
index f58d29853033..54157c15d043 100644
--- a/pkgs/by-name/bi/biboumi/package.nix
+++ b/pkgs/by-name/bi/biboumi/package.nix
@@ -26,13 +26,13 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation {
   pname = "biboumi";
-  version = "9.0-unstable-2025-10-27";
+  version = "9.0-unstable-2026-10-17";
 
   src = fetchFromCodeberg {
     owner = "poezio";
     repo = "biboumi";
-    rev = "61242c35bc825d58c9db4301b5696bc17428bf98";
-    hash = "sha256-BZTqu2Qvfqag9pwymlGrItLbOXQf3VMKQS2+3pxlJbE=";
+    rev = "4fbd270f0b2e704edd2f04099bcd6155a0474960";
+    hash = "sha256-2LmzyIDcjF68V4XE6xNM23zeijGC/hkZnvwnAX0GxDg=";
   };
 
   nativeBuildInputs = [
