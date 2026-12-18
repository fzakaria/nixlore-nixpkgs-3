From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.earn-e-p1: 0.4.2 -> 0.6.0
Date: Fri, 18 Dec 2026 23:02:58 +0000
Message-ID: <604439.patch.d174d94a8e82@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/d174d94a8e825ff91a96d09df987060a021cb44d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/earn-e-p1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/earn-e-p1/default.nix b/pkgs/development/python-modules/earn-e-p1/default.nix
index fc77744e3752..8c960fca91db 100644
--- a/pkgs/development/python-modules/earn-e-p1/default.nix
+++ b/pkgs/development/python-modules/earn-e-p1/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "earn-e-p1";
-  version = "0.4.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Miggets7";
     repo = "earn-e-p1";
     tag = finalAttrs.version;
-    hash = "sha256-JDDM1pc9juCxb4sDZ+pksRvbozGuuQEB4t7YXioZDHI=";
+    hash = "sha256-/jUU31zezQDRe+UV6y3M/ikU/1+3Stzrd18F9AVkwLk=";
   };
 
   build-system = [ hatchling ];
