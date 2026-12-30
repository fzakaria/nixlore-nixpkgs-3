From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtnbdbackup: 2.55 -> 2.57
Date: Wed, 30 Dec 2026 15:16:32 +0000
Message-ID: <609469.patch.12e2cca9bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <609469@nixpkgs.nixlore.dev>
References: <609469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609469/commits/12e2cca9bd8dce3b107adef0204670f4a04658c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtnbdbackup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/virtnbdbackup/package.nix b/pkgs/by-name/vi/virtnbdbackup/package.nix
index 70cb27bf3d74..16b67b980fad 100644
--- a/pkgs/by-name/vi/virtnbdbackup/package.nix
+++ b/pkgs/by-name/vi/virtnbdbackup/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "virtnbdbackup";
-  version = "2.55";
+  version = "2.57";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abbbi";
     repo = "virtnbdbackup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QTsvYtGjNKlZy5KAFoCtDK8QjggCrczp5TWcQJEZUVQ=";
+    hash = "sha256-jSqgzrmDUPVXE3T5nkyqJDQxj85o/OhyYuBKAays0hU=";
   };
 
   build-system = with python3Packages; [
