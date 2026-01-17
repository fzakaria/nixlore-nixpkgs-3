From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantomas: 7.0.3 -> 8.1.8
Date: Sat, 17 Jan 2026 10:40:07 +0000
Message-ID: <480980.patch.c7e5addb3f5e@nixpkgs.nixlore.dev>
In-Reply-To: <480980@nixpkgs.nixlore.dev>
References: <480980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480980/commits/c7e5addb3f5e87d9e9bdb7b15bb31c4cb526e453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fantomas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index 6bb2fccf315b..fef45c4b2c58 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "fantomas";
-  version = "7.0.3";
+  version = "8.1.8";
 
-  nugetHash = "sha256-0XlfV7SxXPDnk/CjkUesJSaH0cxlNHJ+Jj86zNUhkNA=";
+  nugetHash = "sha256-vrtX7z2fPxj3f4cmi8WYnuoUGJLE6Q8g3JMmdS6MRH0=";
 
   meta = {
     description = "F# source code formatter";
