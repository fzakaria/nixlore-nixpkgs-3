From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] unnethack: 6.0.16 -> 6.0.17
Date: Mon, 07 Dec 2026 12:51:16 +0000
Message-ID: <598753.patch.f586c34b38c9@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/f586c34b38c96764bda08f09c3fd9278d0bf3e0c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnethack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index 0e1596765400..53c6c2708475 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "unnethack";
-  version = "6.0.16";
+  version = "6.0.17";
 
   src = fetchFromGitHub {
     owner = "UnNetHack";
     repo = "UnNetHack";
     # releases are not tagged
-    rev = "7618459ee32b62004efb492ab7ac1b47c6852a80";
-    hash = "sha256-MZdwdjP9J+ZGz44eiMdAdMcBW9RW1HWiiZQ1x4dGyPE=";
+    rev = "ab5f063956edb23056fc4778b70f624cdd321163";
+    hash = "sha256-JEpSoxT5h+4xh9W745KSS4oxI18X5A0SShw2HyfeDMk=";
   };
 
   patches = [
