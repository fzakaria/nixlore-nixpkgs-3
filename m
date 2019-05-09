From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] certbot: 0.34.2 -> 0.35.0
Date: Thu, 09 May 2019 17:50:09 +0000
Message-ID: <61203.patch.f43b5d42e674@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203/commits/f43b5d42e674d24f064380b3d424d87a9924cb24
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
index 7ed79075c5fb..fe80742adb69 100644
--- a/pkgs/tools/admin/certbot/default.nix
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "certbot";
-  version = "0.34.2";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "0658awigjxih5j0snrs8iwazhviw9ivq6pib7sy0939haigqf32f";
+    sha256 = "1phrh07w22hkgn7cxm19ksgsnk6xrv96w5rc0ihvsnigwhlfb4ln";
   };
 
   propagatedBuildInputs = with python3Packages; [
