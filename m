From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tageditor: 3.9.11 -> 3.9.12
Date: Sat, 19 Dec 2026 18:36:33 +0000
Message-ID: <604753.patch.41f95a539443@nixpkgs.nixlore.dev>
In-Reply-To: <604753@nixpkgs.nixlore.dev>
References: <604753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604753/commits/41f95a539443318439211b730bec3b31d29a5c8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tageditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tageditor/package.nix b/pkgs/by-name/ta/tageditor/package.nix
index 89539ec7eea8..6046c5e45ae4 100644
--- a/pkgs/by-name/ta/tageditor/package.nix
+++ b/pkgs/by-name/ta/tageditor/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tageditor";
-  version = "3.9.11";
+  version = "3.9.12";
 
   src = fetchFromGitHub {
     owner = "martchus";
     repo = "tageditor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5hOflEaBABu2vjrl0bPFhWHK65+yvoXzQAlb8Ealq+o=";
+    hash = "sha256-CI0/cWZ06oYEZRVrZYoevMAHRmgyBw+wUMsTjBYicrs=";
   };
 
   nativeBuildInputs = [
