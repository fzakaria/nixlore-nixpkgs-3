From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.human-readable: 2.0.3 -> 2.1.0
Date: Mon, 28 Dec 2026 13:32:54 +0000
Message-ID: <608484.patch.83ca4bfc6d96@nixpkgs.nixlore.dev>
In-Reply-To: <608484@nixpkgs.nixlore.dev>
References: <608484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608484/commits/83ca4bfc6d96f17c8515c5802b578b0407dd3121
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/human-readable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/human-readable/default.nix b/pkgs/development/python-modules/human-readable/default.nix
index faa76071c3f1..a709ba2d944a 100644
--- a/pkgs/development/python-modules/human-readable/default.nix
+++ b/pkgs/development/python-modules/human-readable/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "human-readable";
-  version = "2.0.3";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "human_readable";
     inherit (finalAttrs) version;
-    hash = "sha256-P4Ef1W7oZpVyyy7J+FK1PuBwB0jlPDaVcx/9mrT8Uks=";
+    hash = "sha256-XPm9VyqukDpNZEOL4lYXfuHsxi8FCvl/fOL1+g0k110=";
   };
 
   build-system = [
