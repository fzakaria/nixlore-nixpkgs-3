From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spec-cleaner: 1.3.2 -> 1.3.3
Date: Fri, 25 Dec 2026 17:23:11 +0000
Message-ID: <607311.patch.467e27e26bc2@nixpkgs.nixlore.dev>
In-Reply-To: <607311@nixpkgs.nixlore.dev>
References: <607311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607311/commits/467e27e26bc229c990c9cfeaa42e50fd9c3a6103
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spec-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spec-cleaner/package.nix b/pkgs/by-name/sp/spec-cleaner/package.nix
index e65f7681bd70..61b4fbe65cff 100644
--- a/pkgs/by-name/sp/spec-cleaner/package.nix
+++ b/pkgs/by-name/sp/spec-cleaner/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spec-cleaner";
-  version = "1.3.2";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "spec-cleaner";
     tag = "spec-cleaner-${finalAttrs.version}";
-    hash = "sha256-ex+ltPp4bQ101nYETT+vajxUgV5BjnP3vwNkb9pUN54=";
+    hash = "sha256-Ldg/mxDnrwBeirM8XDIDCL+jnaHqocEtclDo1F/LcHQ=";
   };
 
   build-system = [ python3Packages.setuptools ];
