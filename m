From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnslog: 0.1.3 -> 0.1.4
Date: Tue, 29 Dec 2026 01:22:29 +0000
Message-ID: <608763.patch.909239057ef5@nixpkgs.nixlore.dev>
In-Reply-To: <608763@nixpkgs.nixlore.dev>
References: <608763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608763/commits/909239057ef57b77d1a5b02f02dc732ef0c0ece8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnslog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnslog/package.nix b/pkgs/by-name/li/libnslog/package.nix
index 3a8850f380bc..af5981adf8a5 100644
--- a/pkgs/by-name/li/libnslog/package.nix
+++ b/pkgs/by-name/li/libnslog/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnslog";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnslog-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-/JjcqdfvpnCWRwpdlsAjFG4lv97AjA23RmHHtNsEU9A=";
+    hash = "sha256-X48JCRBD2yiOjCyn6joXhTlqY0lwVK/aLqlfRUEOKnw=";
   };
 
   nativeBuildInputs = [
