From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: 2.14.1 -> 2.16.0
Date: Wed, 30 Dec 2026 15:54:56 +0000
Message-ID: <609484.patch.b06868c43f2e@nixpkgs.nixlore.dev>
In-Reply-To: <609484@nixpkgs.nixlore.dev>
References: <609484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609484/commits/b06868c43f2e929cfb2dfa0a69ac9578943582d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linecast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 52e29294945e..eec2876b7290 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.14.1";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xdQNz5dPXD5EYQsIHRDvc0xRksDkMnRBCxXow1EqU6g=";
+    hash = "sha256-DE9vfsDDRcYdOEoUxYP0axjFhi/iE6HYSdO0AKZ/Uqk=";
   };
 
   build-system = [
