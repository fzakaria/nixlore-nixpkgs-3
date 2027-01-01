From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libspiro: 20261208 -> 20261231
Date: Fri, 01 Jan 2027 08:03:11 +0000
Message-ID: <610077.patch.fe83027dd237@nixpkgs.nixlore.dev>
In-Reply-To: <610077@nixpkgs.nixlore.dev>
References: <610077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610077/commits/fe83027dd237454ba813d0f4a3246f161a7d2f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspiro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspiro/package.nix b/pkgs/by-name/li/libspiro/package.nix
index be88bc142c7e..70fc8a61cf4e 100644
--- a/pkgs/by-name/li/libspiro/package.nix
+++ b/pkgs/by-name/li/libspiro/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspiro";
-  version = "20261208";
+  version = "20261231";
 
   src = fetchFromGitHub {
     owner = "fontforge";
     repo = "libspiro";
     rev = finalAttrs.version;
-    sha256 = "sha256-mIADVGy1abMDseHyWOj+xa+YvTVhzaPBFZTD/xloLME=";
+    sha256 = "sha256-wLrjRYUnM9Z3rjACpgOq+pIiUpLIB9j4+zhVGc4LVnw=";
   };
 
   nativeBuildInputs = [
