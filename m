From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keyboard: 0.13.5-unstable-2023-01-31 -> 0.13.5
Date: Sat, 26 Dec 2026 21:02:28 +0000
Message-ID: <607768.patch.3b683ea2188c@nixpkgs.nixlore.dev>
In-Reply-To: <607768@nixpkgs.nixlore.dev>
References: <607768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607768/commits/3b683ea2188c23314f81ef46d9e285516f671459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
index 7d59269338c7..fe7a2d057602 100644
--- a/pkgs/development/python-modules/keyboard/default.nix
+++ b/pkgs/development/python-modules/keyboard/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage {
   pname = "keyboard";
   # the commit tagged v0.13.5 on github actually has version 0.13.4,
   # and fetchPypi reports 404 error; very strange!
-  version = "0.13.5-unstable-2023-01-31";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "boppreh";
