From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfait: 1.2.1 -> 1.2.3
Date: Mon, 21 Dec 2026 22:31:51 +0000
Message-ID: <605746.patch.c17eeecac2dc@nixpkgs.nixlore.dev>
In-Reply-To: <605746@nixpkgs.nixlore.dev>
References: <605746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605746/commits/c17eeecac2dc345181e927f93c8bee48077a7543
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221223151.zFGF3pIIv5Vjzk4tPrptQ9Y4mIuJxHggxy9cCvrXw9o@z>

---
 pkgs/by-name/cf/cfait/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index 6b3539ae995c..4e7117c2544c 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -21,14 +21,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfait";
-  version = "1.2.1";
+  version = "1.2.3";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "trougnouf";
     repo = "cfait";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y5O6+bsfoNC52+YTgptfH8Rv7IORN/m2MwzXh39ofXk=";
+    hash = "sha256-jDr0z5Z+CWuhzYS1WwNjnBbZLA5onjpvbshnqzzcYk8=";
   };
 
   nativeBuildInputs = [
