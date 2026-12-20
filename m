From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liger-kernel: 0.8.6 -> 0.8.7
Date: Sun, 20 Dec 2026 04:25:40 +0000
Message-ID: <604935.patch.7f6aa6dcac2f@nixpkgs.nixlore.dev>
In-Reply-To: <604935@nixpkgs.nixlore.dev>
References: <604935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604935/commits/7f6aa6dcac2fb06869d31d3f60a38112483ce3f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liger-kernel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
index 40fda09b7c8e..af01d063d283 100644
--- a/pkgs/development/python-modules/liger-kernel/default.nix
+++ b/pkgs/development/python-modules/liger-kernel/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "liger-kernel";
-  version = "0.8.6";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "linkedin";
     repo = "liger-kernel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AmzYFl6OknK+p+dkOsllC6MZ+flgZwz4ukYM+yNg7u4=";
+    hash = "sha256-emnVsu86vReFuYQhqYSouqKdonM9YFDRXLDM6hCNlKA=";
   };
 
   build-system = [
