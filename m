From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-lancache-prefill: 3.7.2 -> 3.7.3
Date: Fri, 18 Dec 2026 10:05:57 +0000
Message-ID: <604133.patch.57bdb442373f@nixpkgs.nixlore.dev>
In-Reply-To: <604133@nixpkgs.nixlore.dev>
References: <604133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604133/commits/57bdb442373f45ee1144774ed66295f339eb79e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-lancache-prefill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-lancache-prefill/package.nix b/pkgs/by-name/st/steam-lancache-prefill/package.nix
index 8d6d1327916c..7b7d4e7e97da 100644
--- a/pkgs/by-name/st/steam-lancache-prefill/package.nix
+++ b/pkgs/by-name/st/steam-lancache-prefill/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "steam-lancache-prefill";
-  version = "3.7.2";
+  version = "3.7.3";
 
   src = fetchFromGitHub {
     owner = "tpill90";
     repo = "steam-lancache-prefill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-469AQCuqjjkWElRPea/78CHi1ZBYF7y7O7QxlJb/I48=";
+    hash = "sha256-OK54ouMB4Q4qXWG6HvU0N4ZU5Ipuo8H8AvYL7SJPXls=";
     fetchSubmodules = true;
   };
 
