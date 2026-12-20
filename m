From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.3.1 -> 0.3.2
Date: Sun, 20 Dec 2026 11:42:28 +0000
Message-ID: <605039.patch.232f1d0e1ab2@nixpkgs.nixlore.dev>
In-Reply-To: <605039@nixpkgs.nixlore.dev>
References: <605039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605039/commits/232f1d0e1ab2ac4f3c9a80689a6dbc4caa95c9a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index 9dd42a209933..85f720341523 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-6JIE6hFnC/tg3vD3phm/fp8FGHZnmYUU39ibVv5ZtBI=";
+    hash = "sha256-6GfZvxS1cSn61reISTQUDW7Tj5jqMOpHQbBQKmpSAWc=";
   };
 
   nativeBuildInputs = [
