From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mouseinfo: fix version mismatch
Date: Sun, 27 Dec 2026 10:30:32 +0000
Message-ID: <607986.patch.82be39895290@nixpkgs.nixlore.dev>
In-Reply-To: <607986@nixpkgs.nixlore.dev>
References: <607986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607986/commits/82be398952901c46a49cac5caa2c8bf437784d59
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mouseinfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
index 1cc01a040c0e..1228c857df8d 100644
--- a/pkgs/development/python-modules/mouseinfo/default.nix
+++ b/pkgs/development/python-modules/mouseinfo/default.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage {
   pname = "mouseinfo";
-  version = "0.1.3";
+  version = "0.1.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
